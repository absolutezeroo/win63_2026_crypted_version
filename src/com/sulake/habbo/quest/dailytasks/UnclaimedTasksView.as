package com.sulake.habbo.quest.dailytasks
{
   import _SafePkg_2992._SafeCls_2991;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.quest.dailytasks.tasks.DailyTaskView;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class UnclaimedTasksView implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4593:DailyTasksController;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5362:Vector.<DailyTaskView>;
      
      public function UnclaimedTasksView(param1:DailyTasksController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(param1.assets.getAssetByName("dailytasks_unclaimed_xml").content)) as _SafeCls_2110;
         _SafeStr_5362 = new Vector.<DailyTaskView>();
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         show();
         hide();
         tasksList.autoHideScrollBar = false;
      }
      
      public function tasksCleared() : void
      {
         tasksList.removeListItems();
         for each(var _loc1_ in _SafeStr_5362)
         {
            _loc1_.dispose();
         }
         _SafeStr_5362 = new Vector.<DailyTaskView>();
      }
      
      public function taskAdded(param1:_SafeCls_2991) : void
      {
         var _loc2_:DailyTaskView = new DailyTaskView(param1,_SafeStr_4593);
         _SafeStr_5362.push(_loc2_);
         tasksList.addListItem(_loc2_.window);
      }
      
      public function taskUpdated(param1:int) : void
      {
         var _loc2_:DailyTaskView = getTaskViewById(param1);
         if(_loc2_ == null)
         {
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
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         _window.x = Math.max(_window.x,0);
         _window.y = Math.max(_window.y,0);
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         _window.activate();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function get taskViews() : Vector.<DailyTaskView>
      {
         return _SafeStr_5362;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_5362)
         {
            _loc1_.dispose();
         }
         _SafeStr_5362 = null;
         hide();
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_4593 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get tasksList() : IScrollableListWindow
      {
         return _window.findChildByName("tasks_list") as IScrollableListWindow;
      }
      
      private function get mainContainer() : IItemListWindow
      {
         return _window.findChildByName("main_cont") as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2991 = "_-Eb"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5362 = "_-F11"
 */
