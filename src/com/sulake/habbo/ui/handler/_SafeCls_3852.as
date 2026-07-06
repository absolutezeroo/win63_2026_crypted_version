package com.sulake.habbo.ui.handler
{
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.CustomStackHeightWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class _SafeCls_3852 implements IRoomWidgetHandler
   {
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_4549:CustomStackHeightWidget;
      
      private var _SafeStr_7264:int = -1;
      
      private var _SafeStr_6346:int = -1;
      
      private var _SafeStr_6440:Number = NaN;
      
      public function _SafeCls_3852()
      {
         super();
      }
      
      public function set widget(param1:CustomStackHeightWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function get type() : String
      {
         return "RWE_CUSTOM_STACK_HEIGHT";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         if(_container != null)
         {
            _container.removeUpdateListener(this);
         }
         _container = param1;
         if(_container != null)
         {
            _container.addUpdateListener(this);
         }
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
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
         var _loc6_:RoomEngineToWidgetEvent = null;
         var _loc3_:IRoomObject = null;
         var _loc7_:int = 0;
         var _loc5_:_SafeCls_2302 = null;
         var _loc2_:Boolean = false;
         var _loc4_:Boolean = false;
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               _loc6_ = param1 as RoomEngineToWidgetEvent;
               if(param1 != null && _container.roomEngine != null)
               {
                  _SafeStr_7264 = _loc6_.roomId;
                  _SafeStr_6346 = _loc6_.objectId;
                  _loc3_ = _container.roomEngine.getRoomObject(_loc6_.roomId,_loc6_.objectId,_loc6_.category);
                  if(_loc3_ && validateRights(_loc3_))
                  {
                     if(_SafeStr_4549)
                     {
                        _loc7_ = _loc3_.getModel().getNumber("furniture_type_id");
                        _loc5_ = container.sessionDataManager.getFloorItemData(_loc7_);
                        _loc2_ = _loc5_.className.indexOf("tile_walkmagic") == 0;
                        _loc4_ = _loc3_.getModel().getNumber("furniture_extra") == 1;
                        _SafeStr_4549.open(_SafeStr_6346,getCurrentStackHeight(_loc3_),_loc2_,_loc4_);
                        _SafeStr_6440 = getCurrentStackHeight(_loc3_);
                     }
                  }
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _loc6_ = param1 as RoomEngineToWidgetEvent;
               if(param1 != null && _container.roomEngine != null && _SafeStr_4549 != null)
               {
                  if(_SafeStr_6346 == _loc6_.objectId)
                  {
                     _SafeStr_4549.hide();
                     resetTrackedFurni();
                  }
               }
         }
      }
      
      public function update() : void
      {
         if(_container == null || _container.roomEngine == null || _SafeStr_4549 == null || _SafeStr_4549.mainWindow == null || !_SafeStr_4549.mainWindow.visible)
         {
            return;
         }
         if(_SafeStr_7264 < 0 || _SafeStr_6346 < 0)
         {
            return;
         }
         var _loc1_:IRoomObject = _container.roomEngine.getRoomObject(_SafeStr_7264,_SafeStr_6346,10);
         if(_loc1_ == null || !validateRights(_loc1_))
         {
            return;
         }
         var _loc2_:Number = getCurrentStackHeight(_loc1_);
         if(isNaN(_SafeStr_6440) || _SafeStr_6440 != _loc2_)
         {
            _SafeStr_6440 = _loc2_;
            _SafeStr_4549.updateHeight(_loc1_.getId(),_loc2_);
         }
      }
      
      public function dispose() : void
      {
         if(_container != null)
         {
            _container.removeUpdateListener(this);
         }
         resetTrackedFurni();
         _container = null;
         _SafeStr_4549 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      private function getCurrentStackHeight(param1:IRoomObject) : Number
      {
         if(param1 == null || param1.getLocation() == null)
         {
            return 0;
         }
         var _loc2_:Number = param1.getLocation().z;
         return isNaN(_loc2_) ? 0 : _loc2_;
      }
      
      private function validateRights(param1:IRoomObject = null) : Boolean
      {
         var _loc2_:Boolean = _container.roomSession.isRoomOwner;
         var _loc3_:Boolean = _container.roomSession.roomControllerLevel >= 1;
         var _loc4_:Boolean = _container.sessionDataManager.isAnyRoomController;
         var _loc5_:Boolean = param1 && _container.isOwnerOfFurniture(param1);
         return _loc2_ || _loc4_ || _loc3_ || _loc5_;
      }
      
      private function resetTrackedFurni() : void
      {
         _SafeStr_7264 = -1;
         _SafeStr_6346 = -1;
         _SafeStr_6440 = NaN;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3852 = "_-42E"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6346 = "_-G2d"
 * @identifier _SafeStr_6440 = "_-p1j"
 * @identifier _SafeStr_7264 = "_-A1"
 */
