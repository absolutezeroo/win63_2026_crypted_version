package com.sulake.habbo.quest.dailytasks.tasks
{
   import _SafePkg_2992._SafeCls_2991;
   import _SafePkg_2992._SafeCls_4416;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.ProgressBar;
   import com.sulake.habbo.quest.dailytasks.DailyTasksController;
   import flash.geom.Point;
   
   public class DailyTaskView implements _SafeCls_47, _SafeCls_64
   {
      
      private static var _SafeStr_10407:String = "${image.library.dailytasks.url}";
      
      private static var BACKGROUND_GREEN:uint = 13033652;
      
      private static var _SafeStr_10378:uint = 4960837;
      
      private static var REWARD_GREEN:uint = 10931858;
      
      private static var BACKGROUND_ORANGE:uint = 15916471;
      
      private static var TITLE_ORANGE:uint = 15511865;
      
      private static var REWARD_ORANGE:uint = 15714445;
      
      private static var BACKGROUND_YELLOW:uint = 15725493;
      
      private static var _SafeStr_10440:uint = 14208611;
      
      private static var REWARD_YELLOW:uint = 14804370;
      
      private var _SafeStr_4798:_SafeCls_2991;
      
      private var _SafeStr_4593:DailyTasksController;
      
      private var _window:_SafeCls_2254;
      
      private var _SafeStr_6977:Vector.<DailyTaskRewardView>;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5984:ProgressBar;
      
      private var _SafeStr_8331:Boolean = false;
      
      public function DailyTaskView(param1:_SafeCls_2991, param2:DailyTasksController)
      {
         var _loc4_:DailyTaskRewardView = null;
         super();
         _SafeStr_4798 = param1;
         _SafeStr_4593 = param2;
         _window = param2.view.taskTemplate.clone() as _SafeCls_2254;
         _SafeStr_5984 = new ProgressBar(_SafeStr_4593.questEngine,progressBarContainer,progressBarContainer.width - 8,"quests.tracker.progress",true,new Point(0,0),true);
         _SafeStr_6977 = new Vector.<DailyTaskRewardView>();
         for each(var _loc3_ in _SafeStr_4798.rewards)
         {
            _loc4_ = new DailyTaskRewardView(_loc3_,_SafeStr_4593);
            _SafeStr_6977.push(_loc4_);
            rewardsList.addListItem(_loc4_.window);
         }
         claimButton.addEventListener("WME_CLICK",onClaimClicked);
         initializeUI();
      }
      
      private function initializeUI() : void
      {
         taskTitleTxt.text = localize(_SafeStr_4798.nameLocalizationKey);
         taskDescTxt.text = localize(_SafeStr_4798.descriptionLocalizationKey);
         infoHoverRegion.toolTipCaption = localize(_SafeStr_4798.hintLocalizationKey);
         if(_SafeStr_4798.isBonus)
         {
            _window.color = BACKGROUND_YELLOW;
            rewardTitleBorder.color = REWARD_YELLOW;
            taskNameBorder.color = _SafeStr_10440;
         }
         taskImageStaticBitmap.assetUri = imageUrl;
         updateStatusAndRepeatsUI();
      }
      
      public function updateStatusAndRepeatsUI(param1:Boolean = true) : void
      {
         if(_SafeStr_4798.status == _SafeCls_2991._SafeStr_8608 && Boolean(progressBarContainer.visible) && param1)
         {
            _SafeStr_5984.refresh(_SafeStr_4798.requiredRepeats,_SafeStr_4798.requiredRepeats,_SafeStr_4798.taskId,0);
            _SafeStr_8331 = true;
            return;
         }
         if(_SafeStr_4798.status == _SafeCls_2991._SafeStr_10175)
         {
            if(!dailyTask.isBonus)
            {
               _window.color = BACKGROUND_ORANGE;
               rewardTitleBorder.color = REWARD_ORANGE;
               taskNameBorder.color = TITLE_ORANGE;
            }
            completionContainer.visible = false;
            claimButtonContainer.visible = false;
            progressBarContainer.visible = true;
            _SafeStr_5984.refresh(_SafeStr_4798.repeats,_SafeStr_4798.requiredRepeats,_SafeStr_4798.taskId,0);
         }
         else
         {
            if(!dailyTask.isBonus)
            {
               _window.color = BACKGROUND_GREEN;
               rewardTitleBorder.color = REWARD_GREEN;
               taskNameBorder.color = _SafeStr_10378;
            }
            completionContainer.visible = true;
            claimButtonContainer.visible = true;
            if(_SafeStr_4798.status == _SafeCls_2991._SafeStr_10290)
            {
               claimButton.disable();
               claimButtonText.text = localize("dailytasks.claimed");
            }
            else
            {
               claimButton.enable();
               claimButtonText.text = localize("dailytasks.claim");
            }
            progressBarContainer.visible = false;
         }
      }
      
      private function onClaimClicked(param1:WindowMouseEvent) : void
      {
         claimButton.disable();
         _SafeStr_4593.claimTask(_SafeStr_4798.taskId);
      }
      
      private function get imageUrl() : String
      {
         return _SafeStr_10407 + _SafeStr_4798.taskCode + dailyTask.imageVersion + ".png";
      }
      
      public function get dailyTask() : _SafeCls_2991
      {
         return _SafeStr_4798;
      }
      
      private function localize(param1:String) : String
      {
         return _SafeStr_4593.localizationManager.getLocalization(param1,param1);
      }
      
      public function update(param1:uint) : void
      {
         if(progressBarContainer.visible)
         {
            _SafeStr_5984.updateView(param1);
         }
         if(_SafeStr_8331 && !_SafeStr_5984.isUpdating)
         {
            _SafeStr_8331 = false;
            updateStatusAndRepeatsUI(false);
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         claimButton.removeEventListener("WME_CLICK",onClaimClicked);
         for each(var _loc1_ in _SafeStr_6977)
         {
            _loc1_.dispose();
         }
         _SafeStr_6977 = null;
         _SafeStr_5984.dispose();
         _SafeStr_5984 = null;
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_4798 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_2254
      {
         return _window;
      }
      
      public function get taskNameBorder() : _SafeCls_2254
      {
         return _window.findChildByName("task_name_cont") as _SafeCls_2254;
      }
      
      public function get rewardTitleBorder() : _SafeCls_2254
      {
         return _window.findChildByName("reward_title_border") as _SafeCls_2254;
      }
      
      public function get taskTitleTxt() : ITextWindow
      {
         return _window.findChildByName("task_title_txt") as ITextWindow;
      }
      
      public function get taskDescTxt() : ITextWindow
      {
         return _window.findChildByName("task_desc_txt") as ITextWindow;
      }
      
      public function get infoHoverRegion() : IRegionWindow
      {
         return _window.findChildByName("info_hover_region") as IRegionWindow;
      }
      
      public function get taskImageStaticBitmap() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("task_static_bitmap") as IStaticBitmapWrapperWindow;
      }
      
      public function get completionContainer() : _SafeCls_1828
      {
         return _window.findChildByName("completion_cont") as _SafeCls_1828;
      }
      
      public function get rewardsList() : IItemListWindow
      {
         return _window.findChildByName("rewards_list") as IItemListWindow;
      }
      
      public function get claimButtonContainer() : _SafeCls_1828
      {
         return _window.findChildByName("claim_button_container") as _SafeCls_1828;
      }
      
      public function get claimButtonText() : ITextWindow
      {
         return _window.findChildByName("claim_txt") as ITextWindow;
      }
      
      public function get claimButton() : _SafeCls_2013
      {
         return _window.findChildByName("claim_button") as _SafeCls_2013;
      }
      
      public function get progressBarContainer() : _SafeCls_1828
      {
         return _window.findChildByName("progress_bar_wrapper") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2991 = "_-Eb"
 * @identifier _SafeCls_4416 = "_-Gt"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4798 = "_-D1k"
 * @identifier _SafeStr_5984 = "_-TF"
 * @identifier _SafeStr_6977 = "_-C2z"
 * @identifier _SafeStr_8331 = "_-3d"
 * @identifier _SafeStr_8608 = "_-P2w"
 * @identifier _SafeStr_10175 = "_-Uo"
 * @identifier _SafeStr_10290 = "_-L2h"
 * @identifier _SafeStr_10378 = "_-G1q"
 * @identifier _SafeStr_10407 = "_-n12"
 * @identifier _SafeStr_10440 = "_-KO"
 */
