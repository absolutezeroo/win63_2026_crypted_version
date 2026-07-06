package com.sulake.habbo.roomevents.wired_menu.roomlogs
{
   import _SafePkg_4026.WiredLogPage;
   import _SafePkg_4026._SafeCls_4191;
   import _SafePkg_3730._SafeCls_3729;
   import _SafePkg_3891._SafeCls_3890;
   import com.sulake.core.assets._SafeCls_76;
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
   
   public class WiredRoomLogListController extends _SafeCls_50 implements _SafeCls_2825
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_4550:WiredRoomLogListView;
      
      private var _SafeStr_4734:WiredLogPage;
      
      private var _SafeStr_7303:Boolean;
      
      public function WiredRoomLogListController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3729(onGetPage));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      private function onGetPage(param1:_SafeCls_3729) : void
      {
         var _loc2_:_SafeCls_4191 = param1.getParser();
         if(_loc2_.page.amount != WiredRoomLogsConfig.PAGE_SIZE)
         {
            return;
         }
         if((_SafeStr_4550 == null || !_SafeStr_4550.isShowing()) && !_SafeStr_7303)
         {
            return;
         }
         _SafeStr_4734 = _loc2_.page;
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = new WiredRoomLogListView(this,_windowManager);
         }
         _SafeStr_4550.displayNewPage(!_SafeStr_7303);
         if(!_SafeStr_4550.isShowing())
         {
            _SafeStr_4550.show();
         }
         _SafeStr_7303 = false;
      }
      
      public function send(param1:_SafeCls_3890, param2:Boolean = false) : void
      {
         if(!param2)
         {
            _SafeStr_7303 = true;
         }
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
      
      public function get page() : WiredLogPage
      {
         return _SafeStr_4734;
      }
      
      public function get view() : WiredRoomLogListView
      {
         return _SafeStr_4550;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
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
         _SafeStr_4734 = null;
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
 * @identifier _SafeCls_2825 = "_-qA"
 * @identifier _SafeCls_3729 = "_-Z2X"
 * @identifier _SafeCls_3890 = "_-P1c"
 * @identifier _SafeCls_4191 = "_-62r"
 * @identifier _SafePkg_3730 = "_-S22"
 * @identifier _SafePkg_3891 = "_-X1O"
 * @identifier _SafePkg_4026 = "_-Am"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_7303 = "_-Bt"
 */
