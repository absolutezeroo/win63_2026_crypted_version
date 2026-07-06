package com.sulake.habbo.quest.rewardtrack.view.progress
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ShapeController;
   
   public class RewardTrackMainProgressBarView extends RewardTrackProgressBarViewBase
   {
      
      private var _SafeStr_6453:ShapeController;
      
      public function RewardTrackMainProgressBarView(param1:_SafeCls_1828)
      {
         super(param1);
         _SafeStr_6453 = param1.findChildByName("shape") as ShapeController;
      }
      
      public function refreshByX(param1:int, param2:Boolean) : void
      {
         setRatio(param1 / _container.width,param2);
      }
      
      override protected function render() : void
      {
         super.render();
         if(_SafeStr_6031.width >= _container.width - 4)
         {
            _SafeStr_6453.width = _container.width;
         }
         else if(_SafeStr_6453.width != _SafeStr_6031.width + 4)
         {
            _SafeStr_6453.width = _SafeStr_6031.width + 4;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_6031 = "_-kw"
 * @identifier _SafeStr_6453 = "_-7D"
 */
