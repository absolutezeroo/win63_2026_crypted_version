package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectFurniIconAssetEvent extends RoomObjectEvent
   {
      
      public static const _SafeStr_11678:String = "ROFIAE_LOAD_FURNI_ICON";
      
      private var _SafeStr_9355:Boolean;
      
      private var _SafeStr_8605:int;
      
      private var _SafeStr_7590:String;
      
      public function RoomObjectFurniIconAssetEvent(param1:String, param2:IRoomObject, param3:Boolean, param4:int, param5:String, param6:Boolean = false, param7:Boolean = false)
      {
         super(param1,param2,param6,param7);
         _SafeStr_9355 = param3;
         _SafeStr_8605 = param4;
         _SafeStr_7590 = param5;
      }
      
      public function get wallItem() : Boolean
      {
         return _SafeStr_9355;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get extra() : String
      {
         return _SafeStr_7590;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_9355 = "_-81g"
 * @identifier _SafeStr_11678 = "_-429"
 */
