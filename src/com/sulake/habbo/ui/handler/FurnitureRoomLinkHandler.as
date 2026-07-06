package com.sulake.habbo.ui.handler
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_1804._SafeCls_2162;
   import _SafePkg_2064._SafeCls_2063;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.events.Event;
   
   public class FurnitureRoomLinkHandler implements IRoomWidgetHandler
   {
      
      private static const INTERNAL_LINK_KEY:String = "internalLink";
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _confirmDialog:_SafeCls_1786;
      
      private var _communicationManagerMessageEvents:Vector.<IMessageEvent> = new Vector.<IMessageEvent>();
      
      private var _communicationManager:_SafeCls_73;
      
      private var _SafeStr_7260:int = 0;
      
      private var _SafeStr_5371:String;
      
      public function FurnitureRoomLinkHandler()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_ROOM_LINK";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function set communicationManager(param1:_SafeCls_73) : void
      {
         _communicationManager = param1;
         _communicationManagerMessageEvents.push(_communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2099(onRoomInfo)));
      }
      
      private function onRoomInfo(param1:IMessageEvent) : void
      {
         var message:String;
         var roomName:String;
         var ownerName:String;
         var event:IMessageEvent = param1;
         var p:_SafeCls_2063 = _SafeCls_2099(event).getParser();
         var roomData:_SafeCls_2172 = p.data;
         if(roomData && roomData.flatId == _SafeStr_7260)
         {
            _SafeStr_7260 = 0;
            message = "${room.link.confirmation.message}";
            roomName = roomData.roomName;
            ownerName = roomData.ownerName;
            message = _container.localization.getLocalization("room.link.confirmation.message");
            if(message != null && message.indexOf("%%room_name%%") > -1)
            {
               message = message.replace("%%room_name%%",roomName);
            }
            if(message != null && message.indexOf("%%room_owner%%") > -1)
            {
               message = message.replace("%%room_owner%%",ownerName);
            }
            _confirmDialog = _container.windowManager.confirm("${room.link.confirmation.title}",message,0x10 | 0x20,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               if(_container.roomEngine != null && param2.type == "WE_OK")
               {
                  if(_SafeStr_5371 != null && _SafeStr_5371.length > 0)
                  {
                     (_container.roomEngine as _SafeCls_50).context.createLinkEvent("navigator/goto/" + _SafeStr_5371);
                  }
               }
               param1.dispose();
            });
         }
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
         return ["RETWE_REQUEST_ROOM_LINK"];
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc5_:RoomEngineToWidgetEvent = null;
         var _loc2_:IRoomObject = null;
         var _loc4_:IRoomObjectModel = null;
         var _loc3_:String = null;
         var _loc6_:String = param1.type;
         if("RETWE_REQUEST_ROOM_LINK" === _loc6_)
         {
            _loc5_ = param1 as RoomEngineToWidgetEvent;
            if(param1 != null && _container.roomEngine != null)
            {
               _loc2_ = _container.roomEngine.getRoomObject(_loc5_.roomId,_loc5_.objectId,_loc5_.category);
               if(_loc2_ != null)
               {
                  _loc4_ = _loc2_.getModel();
                  _loc3_ = _loc4_.getStringToStringMap("furniture_data").getValue("internalLink");
                  if(_loc3_ == null || _loc3_.length == 0)
                  {
                     _loc3_ = _loc4_.getString("furniture_internal_link");
                  }
                  if(_loc3_ != null)
                  {
                     if(_container.navigator != null && _container.localization != null)
                     {
                        if(_confirmDialog != null)
                        {
                           _confirmDialog.dispose();
                           _confirmDialog = null;
                        }
                        _SafeStr_5371 = _loc3_;
                        _SafeStr_7260 = parseInt(_loc3_,10);
                        _communicationManager.connection.send(new _SafeCls_2162(_SafeStr_7260,false,false));
                     }
                     else
                     {
                        (_container.roomEngine as _SafeCls_50).context.createLinkEvent("navigator/goto/" + _loc3_);
                     }
                  }
               }
            }
         }
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(_communicationManager)
         {
            for each(var _loc1_ in _communicationManagerMessageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
            _communicationManagerMessageEvents = null;
            _communicationManager = null;
         }
         if(_confirmDialog != null)
         {
            _confirmDialog.dispose();
            _confirmDialog = null;
         }
         _container = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2162 = "_-oR"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_5371 = "_-y1z"
 * @identifier _SafeStr_7260 = "_-JM"
 */
