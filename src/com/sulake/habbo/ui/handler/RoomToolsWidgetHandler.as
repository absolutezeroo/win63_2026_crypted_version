package com.sulake.habbo.ui.handler
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_1804._SafeCls_3799;
   import _SafePkg_2064._SafeCls_2063;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.SessionDataPreferencesEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.roomtools.RoomToolsWidget;
   import flash.events.Event;
   
   public class RoomToolsWidgetHandler implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean;
      
      private var _communicationManagerMessageEvents:Vector.<IMessageEvent> = new Vector.<IMessageEvent>();
      
      private var _communicationManager:_SafeCls_73;
      
      private var _navigator:_SafeCls_93;
      
      private var _SafeStr_4549:RoomToolsWidget;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      public function RoomToolsWidgetHandler()
      {
         super();
      }
      
      public function set widget(param1:RoomToolsWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      private function onRoomInfo(param1:IMessageEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:_SafeCls_2063 = _SafeCls_2099(param1).getParser();
         var _loc4_:_SafeCls_2172 = _loc2_.data;
         if(_loc4_)
         {
            _SafeStr_4549.updateRoomData(_loc4_);
         }
         if(_loc2_.enterRoom)
         {
            if(_loc4_)
            {
               _loc3_ = _loc4_.showOwner ? _SafeStr_4549.localizations.getLocalizationWithParams("room.tool.room.owner.prefix","By") + " " + _loc4_.ownerName : _SafeStr_4549.localizations.getLocalizationWithParams("room.tool.public.room","Public room");
               _SafeStr_4549.showRoomInfo(true,_loc4_.roomName,_loc3_,_loc4_.tags);
               _SafeStr_4549.storeRoomData(_loc4_);
               _SafeStr_4549.enterNewRoom(_loc4_.flatId);
            }
         }
      }
      
      public function toggleRoomInfoWindow() : void
      {
         _navigator.toggleRoomInfoVisibility();
      }
      
      public function goToPrivateRoom(param1:int) : void
      {
         _navigator.goToPrivateRoom(param1);
      }
      
      public function get type() : String
      {
         return "RWE_ROOM_TOOLS";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         if(_container && _container.sessionDataManager)
         {
            _container.sessionDataManager.events.removeEventListener("APUE_UPDATED",onSessionDataPreferences);
         }
         _container = param1;
         if(_container == null)
         {
            return;
         }
         _container.sessionDataManager.events.addEventListener("APUE_UPDATED",onSessionDataPreferences);
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWZTM_ZOOM_TOGGLE"];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      private function onSessionDataPreferences(param1:SessionDataPreferencesEvent) : void
      {
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         _disposed = true;
         if(_communicationManager)
         {
            for each(var _loc1_ in _communicationManagerMessageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
            _communicationManagerMessageEvents = null;
            _communicationManager = null;
         }
         if(_container && _container.sessionDataManager)
         {
            _container.sessionDataManager.events.removeEventListener("APUE_UPDATED",onSessionDataPreferences);
         }
         _navigator = null;
         _SafeStr_4549 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set navigator(param1:_SafeCls_93) : void
      {
         _navigator = param1;
      }
      
      public function get navigator() : _SafeCls_93
      {
         return _navigator;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _container.sessionDataManager;
      }
      
      public function set communicationManager(param1:_SafeCls_73) : void
      {
         _communicationManager = param1;
         _communicationManagerMessageEvents.push(_communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2099(onRoomInfo)));
      }
      
      public function rateRoom() : void
      {
         _container.connection.send(new _SafeCls_3799(1));
      }
      
      public function get canRate() : Boolean
      {
         return _navigator.canRateRoom();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_3799 = "_-H8"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4549 = "_-1m"
 */
