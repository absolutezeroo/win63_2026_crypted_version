package com.sulake.habbo.quest.rewardtrack.view.progress
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.window.utils.AnimatedColor;
   import com.sulake.habbo.window.utils.AnimatedScalar;
   
   public class RewardTrackProgressBarViewBase implements _SafeCls_47
   {
      
      private static const ACCELERATION_PER_MS:Number = 0.00001;
      
      private static const MAX_SPEED_PER_MS:Number = 0.003;
      
      private static const _SafeStr_11080:Number = 0.0001;
      
      private static const FILL_COLOR_TRANSITION_MS:Number = 300;
      
      private static const INCOMPLETE_COLOR:uint = 15443468;
      
      private static const COMPLETE_COLOR:uint = 7450404;
      
      protected var _container:_SafeCls_1828;
      
      protected var _SafeStr_6031:_SafeCls_1828;
      
      protected var _SafeStr_5839:AnimatedScalar;
      
      protected var _SafeStr_5426:Number = 0;
      
      private var _SafeStr_8071:_SafeCls_1728;
      
      private var _completionColor:AnimatedColor;
      
      private var _maxWidth:int;
      
      private var _SafeStr_6645:Boolean;
      
      private var _disposed:Boolean;
      
      public function RewardTrackProgressBarViewBase(param1:_SafeCls_1828, param2:Boolean = false)
      {
         super();
         _container = param1;
         _SafeStr_6031 = param1.findChildByName("progress") as _SafeCls_1828;
         _maxWidth = param1.width;
         _SafeStr_6645 = param2;
         _SafeStr_5839 = new AnimatedScalar(0.00001,0.003,0.0001);
         if(_SafeStr_6645)
         {
            _SafeStr_8071 = _SafeStr_6031.findChildByName("loading_bar");
            _completionColor = new AnimatedColor(300);
            _completionColor.snapTo(15443468,_SafeStr_5426);
         }
      }
      
      public function setRatio(param1:Number, param2:Boolean) : void
      {
         var _loc3_:Number = clampRatio(param1);
         if(param2)
         {
            _SafeStr_5839.setTarget(_loc3_,_SafeStr_5426);
         }
         else
         {
            _SafeStr_5839.snapTo(_loc3_,_SafeStr_5426);
         }
         syncCompletionColor(param2);
         render();
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_5426 += param1;
         var _loc2_:Boolean = _SafeStr_5839.update(_SafeStr_5426);
         if(_SafeStr_6645)
         {
            syncCompletionColor(true);
            _loc2_ = _completionColor.update(_SafeStr_5426) || _loc2_;
         }
         if(_loc2_)
         {
            render();
         }
      }
      
      public function get isUpdating() : Boolean
      {
         return _SafeStr_5839.needsUpdate(_SafeStr_5426,_maxWidth) || _SafeStr_6645 && _completionColor.needsUpdate(_SafeStr_5426);
      }
      
      protected function render() : void
      {
         _SafeStr_6031.width = Math.max(0,Math.min(_maxWidth,Math.round(_maxWidth * _SafeStr_5839.value)));
         if(_SafeStr_6645)
         {
            _SafeStr_8071.color = _completionColor.value;
         }
      }
      
      protected function clampRatio(param1:Number) : Number
      {
         return Math.max(0,Math.min(1,param1));
      }
      
      private function syncCompletionColor(param1:Boolean) : void
      {
         if(!_SafeStr_6645)
         {
            return;
         }
         var _loc2_:uint = _SafeStr_5839.value >= 1 ? 7450404 : 15443468;
         if(param1)
         {
            _completionColor.setTarget(_loc2_,_SafeStr_5426);
         }
         else
         {
            _completionColor.snapTo(_loc2_,_SafeStr_5426);
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _container = null;
         _SafeStr_6031 = null;
         _SafeStr_5839 = null;
         _SafeStr_8071 = null;
         _completionColor = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_5426 = "_-YV"
 * @identifier _SafeStr_5839 = "_-q1A"
 * @identifier _SafeStr_6031 = "_-kw"
 * @identifier _SafeStr_6645 = "_-LL"
 * @identifier _SafeStr_8071 = "_-pe"
 * @identifier _SafeStr_11080 = "_-P1M"
 */
