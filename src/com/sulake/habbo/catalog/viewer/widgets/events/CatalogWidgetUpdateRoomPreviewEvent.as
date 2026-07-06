package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetUpdateRoomPreviewEvent extends Event
   {
      
      private var _SafeStr_8099:String = "default";
      
      private var _SafeStr_7517:String = "default";
      
      private var _SafeStr_7601:String = "1.1";
      
      private var _SafeStr_9473:int = 64;
      
      public function CatalogWidgetUpdateRoomPreviewEvent(param1:String, param2:String, param3:String, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super("UPDATE_ROOM_PREVIEW",param5,param6);
         _SafeStr_7517 = param1;
         _SafeStr_8099 = param2;
         _SafeStr_7601 = param3;
         _SafeStr_9473 = param4;
      }
      
      public function get wallType() : String
      {
         return _SafeStr_8099;
      }
      
      public function get floorType() : String
      {
         return _SafeStr_7517;
      }
      
      public function get landscapeType() : String
      {
         return _SafeStr_7601;
      }
      
      public function get tileSize() : int
      {
         return _SafeStr_9473;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7517 = "_-110"
 * @identifier _SafeStr_7601 = "_-d1"
 * @identifier _SafeStr_8099 = "_-Pm"
 * @identifier _SafeStr_9473 = "_-dV"
 */
