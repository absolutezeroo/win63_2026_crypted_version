package com.sulake.habbo.quest.rewardtrack.view.tasks
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTaskLevel;
   import com.sulake.habbo.quest.rewardtrack.view.progress.RewardTrackTaskProgressBarView;
   import com.sulake.habbo.quest.rewardtrack.view.theme.RewardTrackTheme;
   
   public class RewardTrackTaskLevelView implements _SafeCls_47
   {
      
      private static const _SafeStr_7562:Vector.<RewardTrackTaskLevelView> = new Vector.<RewardTrackTaskLevelView>(0);
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _SafeStr_4804:RewardTrackTask;
      
      private var _SafeStr_6012:RewardTrackTaskLevel;
      
      private var _theme:RewardTrackTheme;
      
      private var _index:int;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5984:RewardTrackTaskProgressBarView;
      
      private var _defaultBorderColor:uint;
      
      private var _disposed:Boolean;
      
      public function RewardTrackTaskLevelView(param1:_SafeCls_1828)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_5984 = new RewardTrackTaskProgressBarView(loadingBar);
         _defaultBorderColor = levelBorder.color;
      }
      
      public static function create(param1:_SafeCls_1828, param2:RewardTrackController, param3:RewardTrackTask, param4:RewardTrackTaskLevel, param5:int, param6:RewardTrackTheme) : RewardTrackTaskLevelView
      {
         var _loc7_:RewardTrackTaskLevelView = _SafeStr_7562.length > 0 ? _SafeStr_7562.pop() : new RewardTrackTaskLevelView(param1);
         _loc7_.initialize(param2,param3,param4,param5,param6);
         return _loc7_;
      }
      
      public function initialize(param1:RewardTrackController, param2:RewardTrackTask, param3:RewardTrackTaskLevel, param4:int, param5:RewardTrackTheme) : void
      {
         _SafeStr_4593 = param1;
         _SafeStr_4804 = param2;
         _SafeStr_6012 = param3;
         _index = param4;
         _theme = param5;
         levelNameText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("reward_track.levels.level","","level",param4 + 1);
         rewardText.text = String(_SafeStr_6012.pointsReward);
         refresh(false);
      }
      
      public function refresh(param1:Boolean) : void
      {
         var _loc2_:Number = _SafeStr_4804.progressRatioFor(_SafeStr_6012);
         _SafeStr_5984.refreshRatio(_loc2_,param1);
         progressText.text = _SafeStr_4804.progressCount + " / " + _SafeStr_6012.requiredCount;
         completedIcon.visible = _loc2_ >= 1;
         lockedIcon.visible = false;
         levelBorder.color = _index == _SafeStr_4804.activeLevelIndex ? _theme.activeColor : _defaultBorderColor;
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_5984.update(param1);
      }
      
      public function recycle() : void
      {
         _SafeStr_4593 = null;
         _SafeStr_4804 = null;
         _SafeStr_6012 = null;
         _theme = null;
         _index = 0;
         _SafeStr_7562.push(this);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_5984.dispose();
         _SafeStr_5984 = null;
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_4804 = null;
         _SafeStr_6012 = null;
         _theme = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function get levelNameText() : ITextWindow
      {
         return _window.findChildByName("level_name") as ITextWindow;
      }
      
      private function get levelBorder() : _SafeCls_2254
      {
         return _window.findChildByName("level_border") as _SafeCls_2254;
      }
      
      private function get progressText() : ITextWindow
      {
         return _window.findChildByName("level_progress_txt") as ITextWindow;
      }
      
      private function get rewardText() : ITextWindow
      {
         return _window.findChildByName("level_reward_txt") as ITextWindow;
      }
      
      private function get completedIcon() : _SafeCls_1728
      {
         return _window.findChildByName("completed_icon");
      }
      
      private function get lockedIcon() : _SafeCls_1728
      {
         return _window.findChildByName("locked_icon");
      }
      
      private function get loadingBar() : _SafeCls_1828
      {
         return _window.findChildByName("loading_bar") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4804 = "_-zm"
 * @identifier _SafeStr_5984 = "_-TF"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7562 = "_-O7"
 */
