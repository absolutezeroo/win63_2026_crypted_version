package com.sulake.habbo.quest.rewardtrack.view.progress
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   
   public class RewardTrackTaskProgressBarView extends RewardTrackProgressBarViewBase
   {
      
      private var _SafeStr_6326:Number = -1;
      
      public function RewardTrackTaskProgressBarView(param1:_SafeCls_1828)
      {
         super(param1,true);
      }
      
      public function refreshRatio(param1:Number, param2:Boolean, param3:Boolean = false) : void
      {
         if(param3 && param2)
         {
            _SafeStr_6326 = param1;
            setRatio(1,true);
            return;
         }
         _SafeStr_6326 = -1;
         setRatio(param1,param2);
      }
      
      public function refreshTask(param1:RewardTrackTask, param2:Boolean, param3:int = -1) : void
      {
         var _loc4_:Boolean = param3 != -1 && param3 != param1.activeLevelIndex;
         refreshRatio(param1.progressRatioFor(param1.activeLevel),param2,_loc4_);
      }
      
      override public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         super.update(param1);
         if(_SafeStr_6326 >= 0 && !isUpdating)
         {
            _loc2_ = _SafeStr_6326;
            _SafeStr_6326 = -1;
            setRatio(_loc2_,false);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_6326 = "_-o1W"
 */
