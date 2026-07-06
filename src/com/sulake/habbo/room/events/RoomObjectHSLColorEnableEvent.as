package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectHSLColorEnableEvent extends RoomObjectEvent
   {
      
      public static const ROOM_BACKGROUND_COLOR:String = "ROHSLCEE_ROOM_BACKGROUND_COLOR";
      
      private var _SafeStr_9204:Boolean;
      
      private var _SafeStr_6701:int;
      
      private var _SafeStr_6829:int;
      
      private var _SafeStr_6793:int;
      
      public function RoomObjectHSLColorEnableEvent(param1:String, param2:IRoomObject, param3:Boolean, param4:int, param5:int, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param7,param8);
         _SafeStr_9204 = param3;
         _SafeStr_6701 = param4;
         _SafeStr_6829 = param5;
         _SafeStr_6793 = param6;
      }
      
      public function get enable() : Boolean
      {
         return _SafeStr_9204;
      }
      
      public function get hue() : int
      {
         return _SafeStr_6701;
      }
      
      public function get saturation() : int
      {
         return _SafeStr_6829;
      }
      
      public function get lightness() : int
      {
         return _SafeStr_6793;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6701 = "_-H16"
 * @identifier _SafeStr_6793 = "_-22l"
 * @identifier _SafeStr_6829 = "_-e1Y"
 * @identifier _SafeStr_9204 = "_-Z2l"
 */
