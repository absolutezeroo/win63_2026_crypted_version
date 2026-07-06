package com.sulake.habbo.quest.dailytasks
{
   import _SafePkg_2992._SafeCls_2991;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.quest.dailytasks.tasks.DailyTaskView;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.utils.getTimer;
   
   public class DailyTasksView implements _SafeCls_47, _SafeCls_64
   {
      
      public static const _SafeStr_11637:int = 500;
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4593:DailyTasksController;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6979:_SafeCls_2254;
      
      private var _SafeStr_7033:_SafeCls_1828;
      
      private var _SafeStr_5362:Vector.<DailyTaskView>;
      
      private var _lastTitleUpdateTime:int = 0;
      
      private var _SafeStr_5758:UnclaimedTasksView;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function DailyTasksView(param1:DailyTasksController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _SafeStr_5362 = new Vector.<DailyTaskView>();
         _window = param2.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("daily_tasks_xml").content),1) as _SafeCls_2110;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         unclaimedButton.addEventListener("WME_CLICK",onUnclaimedTasksOpen);
         getHCButton.addEventListener("WME_CLICK",onGetHcClicked);
         _SafeStr_6979 = tasksList.removeListItemAt(0) as _SafeCls_2254;
         _SafeStr_7033 = (_SafeStr_6979.findChildByName("rewards_list") as IItemListWindow).removeListItemAt(0) as _SafeCls_1828;
         _SafeStr_5758 = new UnclaimedTasksView(_SafeStr_4593,param2);
      }
      
      public function initialize() : void
      {
         for each(var _loc1_ in _SafeStr_4593.tasks)
         {
            taskAdded(_loc1_);
         }
         taskAmountChanged();
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
      }
      
      public function isShowing() : Boolean
      {
         return _windowManager != null && _window != null && _window.parent != null;
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      private function onUnclaimedTasksOpen(param1:WindowMouseEvent) : void
      {
         _SafeStr_5758.show();
      }
      
      private function onGetHcClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:IHabboCatalog = _SafeStr_4593.questEngine.catalog;
         if(_loc2_)
         {
            _loc2_.openCatalogPage("hc_membership","NORMAL");
         }
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function taskAmountChanged() : void
      {
         var _loc1_:Boolean = _SafeStr_5758.taskViews.length > 0;
         extraCont.visible = _loc1_;
         var _loc2_:int = _loc1_ ? extraCont.height + mainContainer.spacing : 0;
         tasksList.y = _loc2_;
         tasksList.height = Math.min(Math.max(_SafeStr_5362.length,1),4) * (taskTemplate.height + tasksList.spacing) - tasksList.spacing;
         hcInfoBar.y = _loc2_ + tasksList.height + mainContainer.spacing;
         _window.height = 33 + _loc2_ + tasksList.height + mainContainer.spacing + hcInfoBar.height + mainContainer.spacing;
         _window.width = tasksList.isScrollBarVisible ? _window.limits.maxWidth : int(_window.limits.minWidth);
         extraCont.width = _window.width;
         hcInfoBar.width = _window.width;
         setHcDoubleDuckets();
      }
      
      private function setHcDoubleDuckets() : void
      {
         var _loc1_:Boolean = _SafeStr_4593.questEngine.sessionDataManager.hasClub;
         if(_loc1_)
         {
            hcDoubleDucketsInfoText.text = _SafeStr_4593.localizationManager.getLocalization("hc.has.double_duckets.info","You get double duckets as you are an HC member!");
         }
         else
         {
            hcDoubleDucketsInfoText.text = _SafeStr_4593.localizationManager.getLocalization("hc.get.double_duckets.info","Get HC membership to gain double duckets!");
         }
         getHCButton.visible = !_loc1_;
      }
      
      public function tasksCleared() : void
      {
         tasksList.removeListItems();
         for each(var _loc1_ in _SafeStr_5362)
         {
            _loc1_.dispose();
         }
         _SafeStr_5362 = new Vector.<DailyTaskView>();
         _SafeStr_5758.tasksCleared();
      }
      
      public function taskAdded(param1:_SafeCls_2991) : void
      {
         if(param1.isExpired)
         {
            _SafeStr_5758.taskAdded(param1);
            return;
         }
         var _loc2_:DailyTaskView = new DailyTaskView(param1,_SafeStr_4593);
         _SafeStr_5362.push(_loc2_);
         tasksList.addListItem(_loc2_.window);
      }
      
      public function taskUpdated(param1:int) : void
      {
         var _loc2_:DailyTaskView = getTaskViewById(param1);
         if(_loc2_ == null)
         {
            _SafeStr_5758.taskUpdated(param1);
            return;
         }
         _loc2_.updateStatusAndRepeatsUI();
      }
      
      public function getTaskViewById(param1:int) : DailyTaskView
      {
         for each(var _loc2_ in _SafeStr_5362)
         {
            if(_loc2_.dailyTask.taskId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc3_ in _SafeStr_5362)
         {
            _loc3_.update(param1);
         }
         var _loc5_:int = 0;
         for each(var _loc2_ in _SafeStr_4593.tasks)
         {
            if(_loc2_.secondsLeft > _loc5_)
            {
               _loc5_ = _loc2_.secondsLeft;
            }
         }
         var _loc4_:Boolean = getTimer() > _lastTitleUpdateTime + 500;
         if(isShowing() && _loc4_)
         {
            if(_loc5_ > 0)
            {
               _window.caption = _SafeStr_4593.localizationManager.getLocalization("dailytasks.title") + " - " + _SafeStr_4593.localizationManager.getLocalizationWithParams("dailytasks.refreshes","Refresh in %time","time",FriendlyTime.getFriendlyTime(_SafeStr_4593.localizationManager,_loc5_));
            }
            else
            {
               _window.caption = _SafeStr_4593.localizationManager.getLocalization("dailytasks.title");
            }
            _lastTitleUpdateTime = getTimer();
         }
         if(_SafeStr_4593.tasks.length == 0 || _loc5_ < -5)
         {
            _SafeStr_4593.requestTasks();
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5758.dispose();
         _SafeStr_5758 = null;
         for each(var _loc1_ in _SafeStr_5362)
         {
            _loc1_.dispose();
         }
         _SafeStr_5362 = null;
         _SafeStr_6979 = null;
         _SafeStr_7033 = null;
         hide();
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         unclaimedButton.removeEventListener("WME_CLICK",onUnclaimedTasksOpen);
         getHCButton.removeEventListener("WME_CLICK",onGetHcClicked);
         _window.dispose();
         _window = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get taskTemplate() : _SafeCls_2254
      {
         return _SafeStr_6979;
      }
      
      public function get rewardTemplate() : _SafeCls_1828
      {
         return _SafeStr_7033;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get unclaimedButton() : _SafeCls_2013
      {
         return _window.findChildByName("unclaimed_btn") as _SafeCls_2013;
      }
      
      private function get tasksList() : IScrollableListWindow
      {
         return _window.findChildByName("tasks_list") as IScrollableListWindow;
      }
      
      private function get mainContainer() : IItemListWindow
      {
         return _window.findChildByName("main_cont") as IItemListWindow;
      }
      
      private function get extraCont() : _SafeCls_1828
      {
         return _window.findChildByName("extra_cont") as _SafeCls_1828;
      }
      
      private function get hcInfoBar() : _SafeCls_1828
      {
         return _window.findChildByName("hc_info_cont") as _SafeCls_1828;
      }
      
      private function get hcDoubleDucketsInfoText() : ITextWindow
      {
         return _window.findChildByName("hc_info_text") as ITextWindow;
      }
      
      private function get getHCButton() : _SafeCls_2013
      {
         return _window.findChildByName("get_hc_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2991 = "_-Eb"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5362 = "_-F11"
 * @identifier _SafeStr_5758 = "_-I2i"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6979 = "_-B"
 * @identifier _SafeStr_7033 = "_-C15"
 * @identifier _SafeStr_11637 = "_-d1u"
 */
