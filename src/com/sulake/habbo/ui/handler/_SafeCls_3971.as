package com.sulake.habbo.ui.handler
{
   import _SafePkg_2437._SafeCls_2800;
   import _SafePkg_2437._SafeCls_3147;
   import _SafePkg_2437._SafeCls_2436;
   import _SafePkg_2609._SafeCls_2985;
   import _SafePkg_2609._SafeCls_3858;
   import _SafePkg_2609._SafeCls_3261;
   import _SafePkg_2942._SafeCls_4163;
   import _SafePkg_2942._SafeCls_4261;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.rentablespace.RentableSpaceDisplayWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class _SafeCls_3971 implements IRoomWidgetHandler
   {
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_4549:RentableSpaceDisplayWidget;
      
      private var _SafeStr_6802:_SafeCls_2800;
      
      private var _SafeStr_6708:_SafeCls_2436;
      
      private var _SafeStr_6844:_SafeCls_3147;
      
      public function _SafeCls_3971()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_RENTABLESPACE";
      }
      
      public function set widget(param1:RentableSpaceDisplayWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _SafeStr_6802 = new _SafeCls_2800(onRentableSpaceStatusMessage);
         _container.connection.addMessageEvent(_SafeStr_6802);
         _SafeStr_6708 = new _SafeCls_2436(onRentableSpaceRentOkMessage);
         _container.connection.addMessageEvent(_SafeStr_6708);
         _SafeStr_6844 = new _SafeCls_3147(onRentableSpaceRentFailedMessage);
         _container.connection.addMessageEvent(_SafeStr_6844);
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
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
         if(_container.roomEngine == null)
         {
            return;
         }
         var _loc3_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc3_.roomId,_loc3_.objectId,_loc3_.category);
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               if(_loc2_ != null)
               {
                  _SafeStr_4549.show(_loc2_);
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _SafeStr_4549.hide(_loc2_);
         }
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6802 != null)
         {
            _container.connection.removeMessageEvent(_SafeStr_6802);
            _SafeStr_6802 = null;
         }
         if(_SafeStr_6708 != null)
         {
            _container.connection.removeMessageEvent(_SafeStr_6708);
            _SafeStr_6708 = null;
         }
         if(_SafeStr_6844 != null)
         {
            _container.connection.removeMessageEvent(_SafeStr_6844);
            _SafeStr_6844 = null;
         }
         _container = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      public function onRentableSpaceRentOkMessage(param1:_SafeCls_2436) : void
      {
         _SafeStr_4549.updateWidgetState();
      }
      
      public function onRentableSpaceRentFailedMessage(param1:_SafeCls_3147) : void
      {
         var _loc2_:_SafeCls_4261 = param1.getParser();
         _SafeStr_4549.showErrorView(_loc2_.reason);
      }
      
      public function onRentableSpaceStatusMessage(param1:_SafeCls_2800) : void
      {
         var _loc2_:_SafeCls_4163 = param1.getParser();
         _SafeStr_4549.populateRentInfo(_loc2_.rented,_loc2_.canRent,_loc2_.canRentErrorCode,_loc2_.renterId,_loc2_.renterName,_loc2_.timeRemaining,_loc2_.price);
      }
      
      public function getRentableSpaceStatus(param1:int) : void
      {
         _container.connection.send(new _SafeCls_2985(param1));
      }
      
      public function cancelRent(param1:int) : void
      {
         _container.connection.send(new _SafeCls_3858(param1));
      }
      
      public function rentSpace(param1:int) : void
      {
         _container.connection.send(new _SafeCls_3261(param1));
      }
      
      public function getUsersClubLevel() : int
      {
         return _container.sessionDataManager.clubLevel;
      }
      
      public function getUsersCreditAmount() : int
      {
         return _container.catalog.getPurse().credits;
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2436 = "_-a28"
 * @identifier _SafeCls_2800 = "_-K1B"
 * @identifier _SafeCls_2985 = "_-Jy"
 * @identifier _SafeCls_3147 = "_-U2Z"
 * @identifier _SafeCls_3261 = "_-M2w"
 * @identifier _SafeCls_3858 = "_-L2U"
 * @identifier _SafeCls_3971 = "_-P1b"
 * @identifier _SafeCls_4163 = "_-P2V"
 * @identifier _SafeCls_4261 = "_-h3"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6708 = "_-A1C"
 * @identifier _SafeStr_6802 = "_-E2F"
 * @identifier _SafeStr_6844 = "_-J3"
 */
