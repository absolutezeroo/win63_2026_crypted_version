package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.window.utils.AnimatedColor;
   import com.sulake.habbo.window.utils.AnimatedScalar;
   
   public class HabbiconProgressBarView implements _SafeCls_47
   {
      
      private static const ACCELERATION_PER_MS:Number = 0.00001;
      
      private static const MAX_SPEED_PER_MS:Number = 0.003;
      
      private static const _SafeStr_11080:Number = 0.0001;
      
      private static const FILL_COLOR_TRANSITION_MS:Number = 250;
      
      private static const INCOMPLETE_COLOR:uint = 5548264;
      
      private static const COMPLETE_COLOR:uint = 7915868;
      
      private static const CAP_OVERSHOOT:int = 4;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_6031:_SafeCls_1828;
      
      private var _fill:_SafeCls_1728;
      
      private var _highlight:_SafeCls_1728;
      
      private var _SafeStr_5839:AnimatedScalar;
      
      private var _fillColor:AnimatedColor;
      
      private var _SafeStr_5426:Number = 0;
      
      private var _maxWidth:int;
      
      private var _disposed:Boolean;
      
      public function HabbiconProgressBarView(param1:_SafeCls_1828)
      {
         super();
         _container = param1;
         _SafeStr_6031 = _container.findChildByName("progress") as _SafeCls_1828;
         _fill = _SafeStr_6031.findChildByName("fill");
         _highlight = _SafeStr_6031.findChildByName("highlight");
         _maxWidth = _container.width;
         _SafeStr_5839 = new AnimatedScalar(0.00001,0.003,0.0001);
         _fillColor = new AnimatedColor(250);
         _fillColor.snapTo(5548264,_SafeStr_5426);
         render();
      }
      
      public function setRatio(param1:Number, param2:Boolean) : void
      {
         var _loc3_:Number = Math.max(0,Math.min(1,param1));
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
         syncCompletionColor(true);
         _loc2_ = _fillColor.update(_SafeStr_5426) || _loc2_;
         if(_loc2_)
         {
            render();
         }
      }
      
      private function render() : void
      {
         var _loc1_:int = Math.max(0,Math.min(_maxWidth,Math.round(_maxWidth * _SafeStr_5839.value)));
         var _loc2_:int = int(_loc1_ >= _maxWidth - 4 ? _maxWidth : _loc1_ + 4);
         _SafeStr_6031.width = _loc1_;
         _SafeStr_6031.visible = _loc1_ > 0;
         _fill.width = Math.max(0,_loc2_);
         _fill.color = _fillColor.value;
         _highlight.width = Math.max(0,_loc2_ - 2);
         _container.invalidate();
      }
      
      private function syncCompletionColor(param1:Boolean) : void
      {
         var _loc2_:uint = _SafeStr_5839.value >= 1 ? 7915868 : 5548264;
         if(param1)
         {
            _fillColor.setTarget(_loc2_,_SafeStr_5426);
         }
         else
         {
            _fillColor.snapTo(_loc2_,_SafeStr_5426);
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
         _fill = null;
         _highlight = null;
         _SafeStr_5839 = null;
         _fillColor = null;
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
 * @identifier _SafeStr_11080 = "_-P1M"
 */
