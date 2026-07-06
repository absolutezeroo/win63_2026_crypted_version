package com.sulake.room.object.logic
{
   import com.sulake.room.events.RoomSpriteMouseEvent;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.events.IEventDispatcher;
   
   public class ObjectLogicBase implements IRoomObjectEventHandler
   {
      
      private var _SafeStr_4546:IEventDispatcher;
      
      private var _SafeStr_5216:IRoomObjectController;
      
      public function ObjectLogicBase()
      {
         super();
      }
      
      public function get eventDispatcher() : IEventDispatcher
      {
         return _SafeStr_4546;
      }
      
      public function set eventDispatcher(param1:IEventDispatcher) : void
      {
         _SafeStr_4546 = param1;
      }
      
      public function getEventTypes() : Array
      {
         return [];
      }
      
      protected function getAllEventTypes(param1:Array, param2:Array) : Array
      {
         var _loc3_:Array = param1.concat();
         for each(var _loc4_ in param2)
         {
            if(_loc3_.indexOf(_loc4_) < 0)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public function dispose() : void
      {
         _SafeStr_5216 = null;
      }
      
      public function set object(param1:IRoomObjectController) : void
      {
         if(_SafeStr_5216 == param1)
         {
            return;
         }
         if(_SafeStr_5216 != null)
         {
            _SafeStr_5216.setEventHandler(null);
         }
         if(param1 == null)
         {
            dispose();
            _SafeStr_5216 = null;
         }
         else
         {
            _SafeStr_5216 = param1;
            _SafeStr_5216.setEventHandler(this);
         }
      }
      
      public function get object() : IRoomObjectController
      {
         return _SafeStr_5216;
      }
      
      public function mouseEvent(param1:RoomSpriteMouseEvent, param2:IRoomGeometry) : void
      {
      }
      
      public function initialize(param1:XML) : void
      {
      }
      
      public function update(param1:int) : void
      {
      }
      
      public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         if(param1 != null)
         {
            if(_SafeStr_5216 != null)
            {
               _SafeStr_5216.setLocation(param1.loc);
               _SafeStr_5216.setDirection(param1.dir);
            }
         }
      }
      
      public function useObject() : void
      {
      }
      
      public function tearDown() : void
      {
      }
      
      public function get widget() : String
      {
         return null;
      }
      
      public function get contextMenu() : String
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_5216 = "_-r1l"
 */
