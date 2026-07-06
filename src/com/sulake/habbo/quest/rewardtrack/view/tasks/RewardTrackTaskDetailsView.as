package com.sulake.habbo.quest.rewardtrack.view.tasks
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTaskLevel;
   import com.sulake.habbo.quest.rewardtrack.view.theme.RewardTrackTheme;
   import flash.geom.Rectangle;
   
   public class RewardTrackTaskDetailsView implements _SafeCls_47
   {
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5521:_SafeCls_1828;
      
      private var _theme:RewardTrackTheme;
      
      private var _SafeStr_4804:RewardTrackTask;
      
      private var _SafeStr_5062:Vector.<RewardTrackTaskLevelView>;
      
      private var _hintInternalLink:String;
      
      private var _disposed:Boolean;
      
      public function RewardTrackTaskDetailsView(param1:RewardTrackController, param2:_SafeCls_1828, param3:_SafeCls_1828, param4:RewardTrackTheme)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2;
         _SafeStr_5521 = param3;
         _theme = param4;
         _SafeStr_5062 = new Vector.<RewardTrackTaskLevelView>();
         hintButton.addEventListener("WME_CLICK",onHintClicked);
         initializeStaffActions();
      }
      
      private function initializeStaffActions() : void
      {
         taskNameRegion.interactiveCursorDisabled = !_SafeStr_4593.canCopyDebugIds;
         if(_SafeStr_4593.canCopyDebugIds)
         {
            taskNameRegion.addEventListener("WME_CLICK",onTaskNameClicked);
         }
      }
      
      public function selectTask(param1:RewardTrackTask, param2:Boolean) : void
      {
         _SafeStr_4804 = param1;
         _window.visible = true;
         taskNameText.text = localize("reward_track." + _SafeStr_4804.track.id + ".task." + _SafeStr_4804.id + ".name");
         taskDescriptionText.text = localize("reward_track." + _SafeStr_4804.track.id + ".task." + _SafeStr_4804.id + ".desc");
         taskImage.assetUri = "reward_track_tasks_" + _SafeStr_4804.actionType.toLowerCase();
         taskHintText.text = localize("reward_track." + _SafeStr_4804.track.id + ".task." + _SafeStr_4804.id + ".hint.desc");
         var _loc3_:String = "reward_track." + _SafeStr_4804.track.id + ".task." + _SafeStr_4804.id + ".hint";
         _hintInternalLink = _SafeStr_4593.getProperty(_loc3_ + ".internal_link");
         hintButton.visible = _hintInternalLink != "";
         hintButton.caption = "${" + _loc3_ + ".button_text}";
         rebuildLevels(param2);
         scrollActiveLevelIntoView();
      }
      
      public function clear() : void
      {
         _SafeStr_4804 = null;
         _window.visible = false;
         levelsList.removeListItems();
         for each(var _loc1_ in _SafeStr_5062)
         {
            _loc1_.recycle();
         }
         _SafeStr_5062 = new Vector.<RewardTrackTaskLevelView>();
      }
      
      public function refresh(param1:Boolean) : void
      {
         for each(var _loc2_ in _SafeStr_5062)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_5062)
         {
            _loc2_.update(param1);
         }
      }
      
      private function rebuildLevels(param1:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc4_:RewardTrackTaskLevel = null;
         var _loc2_:RewardTrackTaskLevelView = null;
         levelsList.removeListItems();
         for each(var _loc3_ in _SafeStr_5062)
         {
            _loc3_.recycle();
         }
         _SafeStr_5062 = new Vector.<RewardTrackTaskLevelView>();
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_4804.levels.length)
         {
            _loc4_ = _SafeStr_4804.levels[_loc5_];
            _loc2_ = RewardTrackTaskLevelView.create(_SafeStr_5521,_SafeStr_4593,_SafeStr_4804,_loc4_,_loc5_,_theme);
            _SafeStr_5062.push(_loc2_);
            levelsList.addListItem(_loc2_.window);
            _loc2_.refresh(param1);
            _loc5_ += 1;
         }
      }
      
      private function scrollActiveLevelIntoView() : void
      {
         if(levelsList.maxScrollV <= 0)
         {
            levelsList.scrollV = 0;
            return;
         }
         var _loc1_:RewardTrackTaskLevelView = _SafeStr_5062[_SafeStr_4804.activeLevelIndex];
         var _loc5_:Rectangle = levelsList.visibleRegion;
         var _loc2_:int = int(_loc1_.window.y);
         var _loc3_:int = _loc2_ + _loc1_.window.height;
         var _loc4_:int = _loc5_.y;
         if(_loc2_ < _loc5_.y)
         {
            _loc4_ = _loc2_;
         }
         else if(_loc3_ > _loc5_.bottom)
         {
            _loc4_ = _loc3_ - _loc5_.height;
         }
         if(_loc4_ != _loc5_.y)
         {
            levelsList.scrollV = _loc4_ / levelsList.maxScrollV;
         }
      }
      
      private function onHintClicked(param1:WindowMouseEvent) : void
      {
         if(_hintInternalLink == "")
         {
            return;
         }
         _SafeStr_4593.context.createLinkEvent(_hintInternalLink);
      }
      
      private function onTaskNameClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.copyTaskId(_SafeStr_4804.id);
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
         hintButton.removeEventListener("WME_CLICK",onHintClicked);
         taskNameRegion.removeEventListener("WME_CLICK",onTaskNameClicked);
         levelsList.removeListItems();
         for each(var _loc1_ in _SafeStr_5062)
         {
            _loc1_.recycle();
         }
         _SafeStr_5062 = null;
         _SafeStr_4593 = null;
         _window = null;
         _SafeStr_5521 = null;
         _theme = null;
         _SafeStr_4804 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get taskNameText() : ITextWindow
      {
         return _window.findChildByName("task_info_name") as ITextWindow;
      }
      
      private function get taskNameRegion() : IRegionWindow
      {
         return _window.findChildByName("task_info_name_region") as IRegionWindow;
      }
      
      private function get taskDescriptionText() : ITextWindow
      {
         return _window.findChildByName("task_info_description") as ITextWindow;
      }
      
      private function get taskImage() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("task_info_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get levelsList() : IScrollableListWindow
      {
         return _window.findChildByName("levels") as IScrollableListWindow;
      }
      
      private function get taskHintText() : ITextWindow
      {
         return _window.findChildByName("task_hint_text") as ITextWindow;
      }
      
      private function get hintButton() : _SafeCls_2013
      {
         return _window.findChildByName("hint_redirect_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4804 = "_-zm"
 * @identifier _SafeStr_5062 = "_-3O"
 * @identifier _SafeStr_5521 = "_-r1J"
 */
