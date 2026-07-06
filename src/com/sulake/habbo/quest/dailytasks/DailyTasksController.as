package com.sulake.habbo.quest.dailytasks
{
   import _SafePkg_2860._SafeCls_2859;
   import _SafePkg_2860._SafeCls_3449;
   import _SafePkg_2860._SafeCls_3179;
   import _SafePkg_1781._SafeCls_2610;
   import _SafePkg_1781._SafeCls_1780;
   import _SafePkg_2992._SafeCls_3213;
   import _SafePkg_2992._SafeCls_3610;
   import _SafePkg_2992._SafeCls_2991;
   import _SafePkg_2992._SafeCls_3575;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.quest.events.UnseenDailyTasksCountUpdateEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.utils.getTimer;
   
   public class DailyTasksController extends _SafeCls_50 implements ILinkEventTracker, _SafeCls_1756, _SafeCls_47, _SafeCls_64
   {
      
      public static const REQUEST_TASKS_TIMEOUT_MS:int = 10000;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _windowManager:_SafeCls_63;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_4550:DailyTasksView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5990:Vector.<_SafeCls_2991>;
      
      private var _SafeStr_10392:Vector.<_SafeCls_2991>;
      
      private var _lastRequestTime:int = 0;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function DailyTasksController(param1:HabboQuestEngine, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _questEngine = param1;
         _SafeStr_5990 = new Vector.<_SafeCls_2991>();
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3179(onActiveDailyTasks));
         _messageEvents.push(new _SafeCls_2859(onTasksAdded));
         _messageEvents.push(new _SafeCls_3449(onTaskUpdated));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "dailytasks/";
      }
      
      public function linkReceived(param1:String) : void
      {
         if(!isEnabled)
         {
            return;
         }
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            showView();
         }
      }
      
      public function toggleView() : void
      {
         if(isShowing())
         {
            hideView();
         }
         else
         {
            showView();
         }
      }
      
      private function showView() : void
      {
         if(!isEnabled)
         {
            return;
         }
         if(!viewExists())
         {
            _SafeStr_4550 = new DailyTasksView(this,_windowManager);
            _SafeStr_4550.initialize();
         }
         _SafeStr_4550.show();
      }
      
      private function hideView() : void
      {
         if(!viewExists())
         {
            return;
         }
         _SafeStr_4550.hide();
      }
      
      private function isShowing() : Boolean
      {
         return viewExists() && _SafeStr_4550.isShowing();
      }
      
      private function viewExists() : Boolean
      {
         return _SafeStr_4550 != null && !_SafeStr_4550.disposed;
      }
      
      public function get isEnabled() : Boolean
      {
         return getBoolean("dailytasks.enabled");
      }
      
      private function clearTasks() : void
      {
         _SafeStr_5990 = new Vector.<_SafeCls_2991>();
         if(viewExists())
         {
            _SafeStr_4550.tasksCleared();
         }
      }
      
      private function addTask(param1:_SafeCls_2991) : void
      {
         if(getTaskById(param1.taskId) != null)
         {
            return;
         }
         if(param1.secondsLeft < 0 && param1.status == _SafeCls_2991._SafeStr_8608)
         {
            _SafeStr_10392.push(param1);
         }
         _SafeStr_5990.push(param1);
         if(viewExists())
         {
            _SafeStr_4550.taskAdded(param1);
         }
      }
      
      private function updateUnseenTasks() : void
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_5990)
         {
            if(_loc1_.status == _SafeCls_2991._SafeStr_8608)
            {
               _loc2_ += 1;
            }
         }
         _questEngine.events.dispatchEvent(new UnseenDailyTasksCountUpdateEvent(_loc2_));
      }
      
      private function updateWindowDimensions() : void
      {
         if(viewExists())
         {
            _SafeStr_4550.taskAmountChanged();
         }
      }
      
      private function onActiveDailyTasks(param1:_SafeCls_3179) : void
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_3213 = param1.getParser() as _SafeCls_3213;
         clearTasks();
         for each(_loc2_ in _loc3_.tasks)
         {
            if(!_loc2_.isBonus)
            {
               addTask(_loc2_);
            }
         }
         for each(_loc2_ in _loc3_.tasks)
         {
            if(_loc2_.isBonus)
            {
               addTask(_loc2_);
            }
         }
         updateWindowDimensions();
         updateUnseenTasks();
      }
      
      private function onTasksAdded(param1:_SafeCls_2859) : void
      {
         var _loc3_:_SafeCls_3610 = param1.getParser() as _SafeCls_3610;
         for each(var _loc2_ in _loc3_.tasks)
         {
            addTask(_loc2_);
         }
         if(_loc3_.tasks.length > 0 && _loc3_.tasks[0].isBonus)
         {
            _questEngine.notifications.addItem(_localizationManager.getLocalization("dailytasks.bonus_available"),"info","icon_daily_tasks_png","dailytasks/open");
         }
         updateWindowDimensions();
         updateUnseenTasks();
      }
      
      private function onTaskUpdated(param1:_SafeCls_3449) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_3575 = param1.getParser() as _SafeCls_3575;
         var _loc2_:_SafeCls_2991 = getTaskById(_loc3_.taskId);
         if(_loc2_ == null)
         {
            requestTasks();
         }
         else
         {
            _loc4_ = _loc2_.status;
            _loc2_.repeats = _loc3_.repeats;
            _loc2_.status = _loc3_.status;
            if(viewExists())
            {
               _SafeStr_4550.taskUpdated(_loc2_.taskId);
            }
            if(_loc4_ != _loc2_.status)
            {
               if(_loc2_.status == _SafeCls_2991._SafeStr_8608)
               {
                  _questEngine.notifications.addItem(_localizationManager.getLocalization("dailytasks.completed.caption"),"info","icon_daily_tasks_png","dailytasks/open");
               }
               else if(_loc2_.status == _SafeCls_2991._SafeStr_10290)
               {
                  _questEngine.notifications.addItem(_localizationManager.getLocalization("dailytasks.claimed.caption"),"info","icon_daily_tasks_png","dailytasks/open");
               }
            }
         }
         updateUnseenTasks();
      }
      
      public function getTaskById(param1:Number) : _SafeCls_2991
      {
         for each(var _loc2_ in _SafeStr_5990)
         {
            if(_loc2_.taskId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get tasks() : Vector.<_SafeCls_2991>
      {
         return _SafeStr_5990;
      }
      
      public function requestTasks() : void
      {
         if(getTimer() <= _lastRequestTime + 10000)
         {
            return;
         }
         _lastRequestTime = getTimer();
         send(new _SafeCls_1780());
      }
      
      public function claimTask(param1:Number) : void
      {
         send(new _SafeCls_2610(param1));
      }
      
      public function update(param1:uint) : void
      {
         if(viewExists())
         {
            _SafeStr_4550.update(param1);
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get questEngine() : HabboQuestEngine
      {
         return _questEngine;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _communicationManager = null;
         _windowManager = null;
         _localizationManager = null;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get view() : DailyTasksView
      {
         return _SafeStr_4550;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1756 = "_-m1b"
 * @identifier _SafeCls_1780 = "_-Y2V"
 * @identifier _SafeCls_2610 = "_-62p"
 * @identifier _SafeCls_2859 = "_-7N"
 * @identifier _SafeCls_2991 = "_-Eb"
 * @identifier _SafeCls_3179 = "_-e1M"
 * @identifier _SafeCls_3213 = "_-81r"
 * @identifier _SafeCls_3449 = "_-Z1c"
 * @identifier _SafeCls_3575 = "_-n5"
 * @identifier _SafeCls_3610 = "_-A2S"
 * @identifier _SafePkg_1781 = "_-A2I"
 * @identifier _SafePkg_2860 = "_-918"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5990 = "_-4L"
 * @identifier _SafeStr_8608 = "_-P2w"
 * @identifier _SafeStr_10290 = "_-L2h"
 * @identifier _SafeStr_10392 = "_-31A"
 */
