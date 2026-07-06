package com.sulake.habbo.quest.rewardtrack.view.tasks
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   import com.sulake.habbo.quest.rewardtrack.view.progress.RewardTrackTaskProgressBarView;
   import com.sulake.habbo.quest.rewardtrack.view.theme.RewardTrackTheme;
   
   public class RewardTrackTaskRowView implements _SafeCls_47
   {
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _SafeStr_7636:RewardTrackTaskListView;
      
      private var _SafeStr_4804:RewardTrackTask;
      
      private var _theme:RewardTrackTheme;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5984:RewardTrackTaskProgressBarView;
      
      private var _defaultBorderColor:uint;
      
      private var _SafeStr_7850:int;
      
      private var _selected:Boolean;
      
      private var _SafeStr_5943:Boolean;
      
      private var _disposed:Boolean;
      
      public function RewardTrackTaskRowView(param1:_SafeCls_1828, param2:RewardTrackController, param3:RewardTrackTaskListView, param4:RewardTrackTask, param5:RewardTrackTheme)
      {
         super();
         _SafeStr_4593 = param2;
         _SafeStr_7636 = param3;
         _SafeStr_4804 = param4;
         _theme = param5;
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_5984 = new RewardTrackTaskProgressBarView(loadingBar);
         _defaultBorderColor = taskBorder.color;
         _window.addEventListener("WME_CLICK",onClick);
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMouseOut);
         _SafeStr_7850 = _SafeStr_4804.activeLevelIndex;
         initialize();
      }
      
      private function initialize() : void
      {
         taskNameText.text = localize("reward_track." + _SafeStr_4804.track.id + ".task." + _SafeStr_4804.id + ".name");
         taskDescriptionText.text = localize("reward_track." + _SafeStr_4804.track.id + ".task." + _SafeStr_4804.id + ".desc");
         taskImage.assetUri = "reward_track_tasks_" + _SafeStr_4804.actionType.toLowerCase();
         refresh(false);
      }
      
      public function refresh(param1:Boolean) : void
      {
         var _loc2_:int = _SafeStr_7850;
         _SafeStr_7850 = _SafeStr_4804.activeLevelIndex;
         _SafeStr_5984.refreshTask(_SafeStr_4804,param1,_loc2_);
         progressText.text = _SafeStr_4804.progressCount + " / " + _SafeStr_4804.activeLevel.requiredCount;
         rewardText.text = String(_SafeStr_4804.activeLevel.pointsReward);
      }
      
      public function setSelected(param1:Boolean) : void
      {
         if(_selected == param1)
         {
            return;
         }
         _selected = param1;
         refreshBorder();
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_5984.update(param1);
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_7636.selectTask(_SafeStr_4804);
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         refreshBorder();
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         refreshBorder();
      }
      
      private function refreshBorder() : void
      {
         if(_selected)
         {
            taskBorder.color = _theme.activeColor;
         }
         else if(_SafeStr_5943)
         {
            taskBorder.color = _theme.lightColor;
         }
         else
         {
            taskBorder.color = _defaultBorderColor;
         }
      }
      
      private function localize(param1:String) : String
      {
         return _SafeStr_4593.localizationManager.getLocalization(param1,param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _window.removeEventListener("WME_CLICK",onClick);
         _window.removeEventListener("WME_OVER",onMouseOver);
         _window.removeEventListener("WME_OUT",onMouseOut);
         _SafeStr_5984.dispose();
         _SafeStr_5984 = null;
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_7636 = null;
         _SafeStr_4804 = null;
         _theme = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get task() : RewardTrackTask
      {
         return _SafeStr_4804;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function get taskNameText() : ITextWindow
      {
         return _window.findChildByName("task_name") as ITextWindow;
      }
      
      private function get taskDescriptionText() : ITextWindow
      {
         return _window.findChildByName("task_description") as ITextWindow;
      }
      
      private function get taskBorder() : _SafeCls_2254
      {
         return _window.findChildByName("task_border") as _SafeCls_2254;
      }
      
      private function get progressText() : ITextWindow
      {
         return _window.findChildByName("task_progress_txt") as ITextWindow;
      }
      
      private function get rewardText() : ITextWindow
      {
         return _window.findChildByName("track_reward_txt") as ITextWindow;
      }
      
      private function get taskImage() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("task_image") as IStaticBitmapWrapperWindow;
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
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4804 = "_-zm"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_5984 = "_-TF"
 * @identifier _SafeStr_7636 = "_-B2r"
 * @identifier _SafeStr_7850 = "_-C1h"
 */
