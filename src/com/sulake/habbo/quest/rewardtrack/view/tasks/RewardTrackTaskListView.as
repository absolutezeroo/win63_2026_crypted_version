package com.sulake.habbo.quest.rewardtrack.view.tasks
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   import com.sulake.habbo.quest.rewardtrack.view.theme.RewardTrackTheme;
   
   public class RewardTrackTaskListView implements _SafeCls_47
   {
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6979:_SafeCls_1828;
      
      private var _SafeStr_5903:RewardTrackTaskDetailsView;
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _theme:RewardTrackTheme;
      
      private var _SafeStr_4691:int = 0;
      
      private var _SafeStr_5628:Vector.<RewardTrackTaskFilterButtonView>;
      
      private var _SafeStr_5680:Vector.<RewardTrackTaskRowView>;
      
      private var _SafeStr_5002:RewardTrackTask;
      
      private var _SafeStr_8204:Boolean;
      
      private var _disposed:Boolean;
      
      public function RewardTrackTaskListView(param1:RewardTrackController, param2:_SafeCls_1828, param3:_SafeCls_1828, param4:RewardTrackTaskDetailsView, param5:RewardTrack, param6:RewardTrackTheme)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2;
         _SafeStr_6979 = param3;
         _SafeStr_5903 = param4;
         _SafeStr_4821 = param5;
         _theme = param6;
         _SafeStr_5628 = new Vector.<RewardTrackTaskFilterButtonView>();
         _SafeStr_5680 = new Vector.<RewardTrackTaskRowView>();
         getPremiumButton.addEventListener("WME_CLICK",onGetPremiumClicked);
         initializeFilters();
         initializeTasks();
      }
      
      private function initializeFilters() : void
      {
         var _loc1_:IRegionWindow = tabSelection.removeListItemAt(0) as IRegionWindow;
         var _loc3_:IRegionWindow = tabSelection.removeListItemAt(0) as IRegionWindow;
         var _loc2_:IRegionWindow = tabSelection.removeListItemAt(0) as IRegionWindow;
         _SafeStr_5628.push(new RewardTrackTaskFilterButtonView(_loc1_,0,"reward_track.tasks.tab.all_tasks",this,_theme));
         _SafeStr_5628.push(new RewardTrackTaskFilterButtonView(_loc3_,1,"reward_track.tasks.tab.in_progress",this,_theme));
         _SafeStr_5628.push(new RewardTrackTaskFilterButtonView(_loc2_,2,"reward_track.tasks.tab.completed",this,_theme));
         for each(var _loc4_ in _SafeStr_5628)
         {
            tabSelection.addListItem(_loc4_.window);
         }
         refreshFilterButtons();
      }
      
      private function initializeTasks() : void
      {
         for each(var _loc1_ in _SafeStr_4821.tasks)
         {
            _SafeStr_5680.push(new RewardTrackTaskRowView(_SafeStr_6979,_SafeStr_4593,this,_loc1_,_theme));
         }
         applyFilter();
         refresh(false);
      }
      
      public function setFilter(param1:int) : void
      {
         if(_SafeStr_4691 == param1)
         {
            return;
         }
         _SafeStr_4691 = param1;
         refreshFilterButtons();
         applyFilter();
      }
      
      public function selectTask(param1:RewardTrackTask) : void
      {
         var _loc3_:RewardTrackTaskRowView = null;
         if(_SafeStr_5002 != null && _SafeStr_5002 != param1)
         {
            _loc3_ = getRowView(_SafeStr_5002);
            if(_loc3_ != null)
            {
               _loc3_.setSelected(false);
            }
         }
         _SafeStr_5002 = param1;
         var _loc2_:RewardTrackTaskRowView = getRowView(_SafeStr_5002);
         if(_loc2_ != null)
         {
            _loc2_.setSelected(true);
         }
         _SafeStr_5903.selectTask(param1,_SafeStr_8204);
      }
      
      public function refresh(param1:Boolean) : void
      {
         _SafeStr_8204 = param1;
         refreshTasksCompletion();
         refreshPremiumInfo();
         for each(var _loc2_ in _SafeStr_5680)
         {
            _loc2_.refresh(param1);
         }
         if(_SafeStr_5002 != null)
         {
            _SafeStr_5903.refresh(param1);
         }
         applyFilter();
      }
      
      public function taskProgressUpdated(param1:RewardTrackTask, param2:Boolean, param3:Boolean, param4:Boolean) : void
      {
         _SafeStr_8204 = param4;
         var _loc5_:RewardTrackTaskRowView = getRowView(param1);
         if(_loc5_ != null)
         {
            _loc5_.refresh(param4);
         }
         if(param3 != param1.isComplete)
         {
            refreshTasksCompletion();
         }
         if(hasFilterMembershipChanged(param1,param2,param3))
         {
            applyFilter();
         }
         if(_SafeStr_5002 == param1)
         {
            _SafeStr_5903.refresh(param4);
         }
      }
      
      public function premiumUpdated() : void
      {
         refreshPremiumInfo();
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_5680)
         {
            _loc2_.update(param1);
         }
         _SafeStr_5903.update(param1);
      }
      
      private function applyFilter() : void
      {
         tasksList.removeListItems();
         var _loc1_:RewardTrackTask = null;
         for each(var _loc2_ in _SafeStr_5680)
         {
            if(matchesFilter(_loc2_.task))
            {
               tasksList.addListItem(_loc2_.window);
               if(_loc1_ == null)
               {
                  _loc1_ = _loc2_.task;
               }
            }
         }
         if(_SafeStr_5002 == null || !matchesFilter(_SafeStr_5002))
         {
            if(_loc1_ != null)
            {
               selectTask(_loc1_);
            }
            else
            {
               clearSelectedTask();
               _SafeStr_5903.clear();
            }
         }
      }
      
      private function clearSelectedTask() : void
      {
         var _loc1_:RewardTrackTaskRowView = null;
         if(_SafeStr_5002 != null)
         {
            _loc1_ = getRowView(_SafeStr_5002);
            if(_loc1_ != null)
            {
               _loc1_.setSelected(false);
            }
         }
         _SafeStr_5002 = null;
      }
      
      private function matchesFilter(param1:RewardTrackTask) : Boolean
      {
         if(_SafeStr_4691 == 1)
         {
            return param1.hasProgress && !param1.isComplete;
         }
         if(_SafeStr_4691 == 2)
         {
            return param1.isComplete;
         }
         return true;
      }
      
      private function hasFilterMembershipChanged(param1:RewardTrackTask, param2:Boolean, param3:Boolean) : Boolean
      {
         if(_SafeStr_4691 == 1)
         {
            return param2 != param1.hasProgress || param3 != param1.isComplete;
         }
         if(_SafeStr_4691 == 2)
         {
            return param3 != param1.isComplete;
         }
         return false;
      }
      
      private function getRowView(param1:RewardTrackTask) : RewardTrackTaskRowView
      {
         for each(var _loc2_ in _SafeStr_5680)
         {
            if(_loc2_.task == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function refreshTasksCompletion() : void
      {
         tasksCompletionText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("reward_track.tasks.progress","","progress",_SafeStr_4821.completedTaskCount,"total",_SafeStr_4821.totalTaskCount);
      }
      
      private function refreshPremiumInfo() : void
      {
         rewardInfo.visible = !_SafeStr_4821.hasPremiumConfig || _SafeStr_4821.premium;
         rewardInfoNotPremium.visible = _SafeStr_4821.hasPremiumConfig && !_SafeStr_4821.premium;
      }
      
      private function refreshFilterButtons() : void
      {
         for each(var _loc1_ in _SafeStr_5628)
         {
            _loc1_.setActive(_loc1_.window == _SafeStr_5628[_SafeStr_4691].window);
         }
      }
      
      private function onGetPremiumClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.openPremiumPurchaseConfirmation(_SafeStr_4821);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         getPremiumButton.removeEventListener("WME_CLICK",onGetPremiumClicked);
         tasksList.removeListItems();
         for each(var _loc1_ in _SafeStr_5680)
         {
            _loc1_.dispose();
         }
         for each(var _loc2_ in _SafeStr_5628)
         {
            _loc2_.dispose();
         }
         _SafeStr_5680 = null;
         _SafeStr_5628 = null;
         _SafeStr_4593 = null;
         _window = null;
         _SafeStr_6979 = null;
         _SafeStr_5903 = null;
         _SafeStr_4821 = null;
         _theme = null;
         _SafeStr_5002 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get tasksCompletionText() : ITextWindow
      {
         return _window.findChildByName("tasks_completion_txt") as ITextWindow;
      }
      
      private function get tabSelection() : IItemListWindow
      {
         return _window.findChildByName("tab_selection") as IItemListWindow;
      }
      
      private function get tasksList() : IScrollableListWindow
      {
         return _window.findChildByName("tasks") as IScrollableListWindow;
      }
      
      private function get rewardInfo() : _SafeCls_1828
      {
         return _window.findChildByName("reward_info") as _SafeCls_1828;
      }
      
      private function get rewardInfoNotPremium() : _SafeCls_1828
      {
         return _window.findChildByName("reward_info_not_premium") as _SafeCls_1828;
      }
      
      private function get getPremiumButton() : _SafeCls_2013
      {
         return _window.findChildByName("get_premium_btn") as _SafeCls_2013;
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
 * @identifier _SafeStr_4691 = "_-bS"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_5002 = "_-02J"
 * @identifier _SafeStr_5628 = "_-IE"
 * @identifier _SafeStr_5680 = "_-gC"
 * @identifier _SafeStr_5903 = "_-A20"
 * @identifier _SafeStr_6979 = "_-B"
 * @identifier _SafeStr_8204 = "_-02D"
 */
