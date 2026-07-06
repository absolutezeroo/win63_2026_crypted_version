package com.sulake.habbo.ui.handler
{
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.object.data._SafeCls_3174;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.highscore.HighScoreDisplayWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class _SafeCls_3964 implements IRoomWidgetHandler
   {
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_4549:HighScoreDisplayWidget = null;
      
      private var _SafeStr_5502:RoomEngineObjectEvent = null;
      
      public function _SafeCls_3964()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get type() : String
      {
         return "RWE_HIGH_SCORE_DISPLAY";
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function set widget(param1:HighScoreDisplayWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _container.addUpdateListener(this);
      }
      
      public function dispose() : void
      {
         if(_container)
         {
            _container.removeUpdateListener(this);
         }
         _SafeStr_5769 = true;
         _container = null;
         _SafeStr_4549 = null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RETWE_REQUEST_HIGH_SCORE_DISPLAY","RETWE_REQUEST_HIDE_HIGH_SCORE_DISPLAY"];
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc4_:RoomEngineObjectEvent = null;
         var _loc2_:IRoomObject = null;
         var _loc5_:IRoomObjectModel = null;
         var _loc3_:_SafeCls_3174 = null;
         if(disposed || param1 == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "RETWE_REQUEST_HIGH_SCORE_DISPLAY":
               _loc4_ = RoomEngineObjectEvent(param1);
               _loc2_ = _container.roomEngine.getRoomObject(_loc4_.roomId,_loc4_.objectId,_loc4_.category);
               if(_loc2_ != null)
               {
                  _loc5_ = _loc2_.getModel();
                  if(_loc5_ != null)
                  {
                     _loc3_ = new _SafeCls_3174();
                     _loc3_.initializeFromRoomObjectModel(_loc5_);
                     _SafeStr_4549.open(_loc4_.objectId,_loc4_.roomId,_loc3_);
                  }
                  _SafeStr_5502 = _loc4_;
               }
               break;
            case "RETWE_REQUEST_HIDE_HIGH_SCORE_DISPLAY":
               _loc4_ = RoomEngineObjectEvent(param1);
               if(_loc4_.roomId == _SafeStr_4549.roomId && _loc4_.objectId == _SafeStr_4549.roomObjId)
               {
                  _SafeStr_4549.close();
               }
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
      
      public function update() : void
      {
         var _loc1_:IRoomObject = null;
         var _loc2_:Point = null;
         if(_SafeStr_5502 && _SafeStr_4549.isOpen && _SafeStr_4549.roomId == _SafeStr_5502.roomId && _SafeStr_4549.roomObjId == _SafeStr_5502.objectId)
         {
            _loc1_ = _container.roomEngine.getRoomObject(_SafeStr_5502.roomId,_SafeStr_5502.objectId,_SafeStr_5502.category);
            if(_loc1_ != null)
            {
               _loc2_ = _container.roomEngine.getRoomObjectScreenLocation(_SafeStr_5502.roomId,_SafeStr_5502.objectId,_SafeStr_5502.category);
               if(_loc2_ != null)
               {
                  _SafeStr_4549.setRelativePositionToRoomObjectAt(_loc2_.x,_loc2_.y);
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3174 = "_-81N"
 * @identifier _SafeCls_3964 = "_-E1i"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5502 = "_-I2O"
 * @identifier _SafeStr_5769 = "_-P3"
 */
