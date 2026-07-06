package com.sulake.habbo.roomevents.wired_menu.variables_management.detail
{
   import _SafePkg_2493._SafeCls_3146;
   import _SafePkg_2493._SafeCls_2757;
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_4074.WiredUserPermanentVariablesList;
   import _SafePkg_4074._SafeCls_4203;
   import _SafePkg_4074._SafeCls_4091;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.utils.Dictionary;
   
   public class VariableManagementDetailController extends _SafeCls_50 implements IVariableManagementDetailController
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_4550:VariableManagementDetailView;
      
      private var _SafeStr_4556:WiredUserPermanentVariablesList;
      
      private var _SafeStr_6056:Dictionary = new Dictionary();
      
      public function VariableManagementDetailController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3146(onGetData));
         _messageEvents.push(new _SafeCls_2757(onGetResult));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      private function onGetData(param1:_SafeCls_3146) : void
      {
         var event:_SafeCls_3146 = param1;
         var parser:_SafeCls_4091 = event.getParser();
         roomEvents.variablesSynchronizer.getAllVariables((function():*
         {
            var variablesReceived:Function;
            return variablesReceived = function(param1:Vector.<WiredVariable>):void
            {
               initializeData(param1,parser.list);
            };
         })());
      }
      
      private function initializeData(param1:Vector.<WiredVariable>, param2:WiredUserPermanentVariablesList) : void
      {
         _SafeStr_4556 = param2;
         _SafeStr_6056 = new Dictionary();
         for each(var _loc3_ in param1)
         {
            _SafeStr_6056[_loc3_.variableId] = _loc3_;
         }
         dataIsReady();
      }
      
      private function dataIsReady() : void
      {
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = new VariableManagementDetailView(this,_windowManager);
         }
         _SafeStr_4550.displayNewData();
         if(!_SafeStr_4550.isShowing())
         {
            _SafeStr_4550.show();
         }
      }
      
      private function onGetResult(param1:_SafeCls_2757) : void
      {
         var _loc2_:_SafeCls_4203 = param1.getParser();
         var _loc3_:Boolean = _loc2_.success;
         if(!_loc3_)
         {
            _roomEvents.notifications.addItem("${wiredmenu.variable_management_detail.notification.modification_failed}","wired");
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),setWindowManager),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"REE_DISPOSED",
            "callback":roomEventHandler
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_STARTED",
            "callback":roomSessionEventHandler
         }])]);
      }
      
      private function roomSessionEventHandler(param1:RoomSessionEvent) : void
      {
      }
      
      private function setWindowManager(param1:_SafeCls_63) : void
      {
         _windowManager = param1;
      }
      
      private function roomEventHandler(param1:RoomEngineEvent) : void
      {
         if(_roomEngine == null)
         {
            return;
         }
         var _loc2_:String = param1.type;
         if("REE_DISPOSED" === _loc2_)
         {
            if(_SafeStr_4550 != null)
            {
               _SafeStr_4550.hide();
            }
         }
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
      
      public function get data() : WiredUserPermanentVariablesList
      {
         return _SafeStr_4556;
      }
      
      public function get view() : VariableManagementDetailView
      {
         return _SafeStr_4550;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function get variablesById() : Dictionary
      {
         return _SafeStr_6056;
      }
      
      override public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      override public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_4556 = null;
         _communicationManager = null;
         _localizationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _roomEngine = null;
         _roomEvents = null;
         _disposed = true;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2757 = "_-Df"
 * @identifier _SafeCls_3146 = "_-D21"
 * @identifier _SafeCls_4091 = "_-v1c"
 * @identifier _SafeCls_4203 = "_-H11"
 * @identifier _SafePkg_2493 = "_-H2B"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_6056 = "_-Rh"
 */
