package com.sulake.habbo.room.events
{
   public class RoomEngineDimmerStateEvent extends RoomEngineEvent
   {
      
      public static const _SafeStr_10267:String = "REDSE_ROOM_COLOR";
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9483:int;
      
      private var _SafeStr_7207:int;
      
      private var _color:uint;
      
      private var _SafeStr_7330:int;
      
      private var _SafeStr_4841:int;
      
      public function RoomEngineDimmerStateEvent(param1:int, param2:int, param3:int, param4:int, param5:int, param6:uint, param7:uint, param8:Boolean = false, param9:Boolean = false)
      {
         super("REDSE_ROOM_COLOR",param1,param8,param9);
         _SafeStr_4841 = param2;
         _SafeStr_4597 = param3;
         _SafeStr_9483 = param4;
         _SafeStr_7207 = param5;
         _color = param6;
         _SafeStr_7330 = param7;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get presetId() : int
      {
         return _SafeStr_9483;
      }
      
      public function get effectId() : int
      {
         return _SafeStr_7207;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get brightness() : uint
      {
         return _SafeStr_7330;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_7207 = "_-S1O"
 * @identifier _SafeStr_7330 = "_-S19"
 * @identifier _SafeStr_9483 = "_-X1x"
 * @identifier _SafeStr_10267 = "_-d1p"
 */
