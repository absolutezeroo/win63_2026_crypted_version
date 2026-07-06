package com.sulake.habbo.ui.handler
{
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.events.RoomSessionPresentEvent;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetEcotronBoxDataUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetEcotronBoxOpenMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniToWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class FurnitureEcotronBoxWidgetHandler implements IRoomWidgetHandler, _SafeCls_1739
   {
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_4841:int = -1;
      
      private var _name:String = "";
      
      public function FurnitureEcotronBoxWidgetHandler()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get type() : String
      {
         return "RWE_FURNI_ECOTRONBOX_WIDGET";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         _container = null;
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWFWM_MESSAGE_REQUEST_ECOTRONBOX","RWEBOM_OPEN_ECOTRONBOX","RWEBOM_ECOTRONBOX_OPENED"];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         var _loc7_:RoomWidgetFurniToWidgetMessage = null;
         var _loc5_:IRoomObject = null;
         var _loc11_:IRoomObjectModel = null;
         var _loc10_:String = null;
         var _loc6_:int = 0;
         var _loc9_:_SafeCls_2302 = null;
         var _loc8_:String = null;
         var _loc2_:Boolean = false;
         var _loc3_:RoomWidgetEcotronBoxDataUpdateEvent = null;
         var _loc4_:RoomWidgetEcotronBoxOpenMessage = null;
         switch(param1.type)
         {
            case "RWFWM_MESSAGE_REQUEST_ECOTRONBOX":
               _loc7_ = param1 as RoomWidgetFurniToWidgetMessage;
               _loc5_ = _container.roomEngine.getRoomObject(_loc7_.roomId,_loc7_.id,_loc7_.category);
               if(_loc5_ != null)
               {
                  _loc11_ = _loc5_.getModel();
                  if(_loc11_ != null)
                  {
                     _SafeStr_4841 = _loc7_.id;
                     _loc10_ = _loc11_.getString("furniture_data");
                     if(_loc10_ == null)
                     {
                        return null;
                     }
                     _loc6_ = _loc11_.getNumber("furniture_type_id");
                     _loc9_ = _container.sessionDataManager.getFloorItemData(_loc6_);
                     _loc8_ = _loc9_ != null ? _loc9_.className : "";
                     _loc2_ = _container.roomSession.isRoomOwner || _container.sessionDataManager.isAnyRoomController;
                     _loc3_ = new RoomWidgetEcotronBoxDataUpdateEvent("RWEBDUE_PACKAGEINFO",_loc7_.id,_loc10_,_loc8_,_loc2_);
                     _container.events.dispatchEvent(_loc3_);
                  }
               }
               break;
            case "RWEBOM_OPEN_ECOTRONBOX":
               _loc4_ = param1 as RoomWidgetEcotronBoxOpenMessage;
               if(_loc4_.objectId != _SafeStr_4841)
               {
                  return null;
               }
               if(_container != null && _container.roomSession != null)
               {
                  _container.roomSession.sendPresentOpenMessage(_loc4_.objectId);
               }
         }
         return null;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc3_:RoomWidgetEcotronBoxDataUpdateEvent = new RoomWidgetEcotronBoxDataUpdateEvent("RWEBDUE_CONTENTS",0,_name,"",false,param2);
         _container.events.dispatchEvent(_loc3_);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RSPE_PRESENT_OPENED"];
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc5_:RoomSessionPresentEvent = null;
         var _loc4_:_SafeCls_2163 = null;
         var _loc2_:_SafeCls_2302 = null;
         var _loc3_:RoomWidgetEcotronBoxDataUpdateEvent = null;
         if(param1 == null)
         {
            return;
         }
         if(_container != null && _container.events != null && param1 != null)
         {
            var _loc6_:String = param1.type;
            if("RSPE_PRESENT_OPENED" === _loc6_)
            {
               _loc5_ = param1 as RoomSessionPresentEvent;
               if(_loc5_ != null)
               {
                  _loc4_ = null;
                  _name = "";
                  if(_loc5_.itemType == "s")
                  {
                     _loc4_ = _container.roomEngine.getFurnitureIcon(_loc5_.classId,this);
                     _loc2_ = _container.sessionDataManager.getFloorItemData(_loc5_.classId);
                  }
                  else if(_loc5_.itemType == "i")
                  {
                     _loc4_ = _container.roomEngine.getWallItemIcon(_loc5_.classId,this);
                     _loc2_ = _container.sessionDataManager.getWallItemData(_loc5_.classId);
                  }
                  if(_loc2_ != null)
                  {
                     _name = _loc2_.localizedName;
                  }
                  if(_loc4_ != null)
                  {
                     _loc3_ = new RoomWidgetEcotronBoxDataUpdateEvent("RWEBDUE_CONTENTS",0,_name,"",false,_loc4_.data);
                     _container.events.dispatchEvent(_loc3_);
                  }
               }
            }
         }
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5769 = "_-P3"
 */
