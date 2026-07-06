package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectDimmerStateUpdateEvent extends RoomObjectEvent
   {
      
      public static const _SafeStr_10267:String = "RODSUE_DIMMER_STATE";
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9483:int;
      
      private var _SafeStr_7207:int;
      
      private var _color:uint;
      
      private var _SafeStr_7330:int;
      
      public function RoomObjectDimmerStateUpdateEvent(param1:IRoomObject, param2:int, param3:int, param4:int, param5:uint, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super("RODSUE_DIMMER_STATE",param1,param7,param8);
         _SafeStr_4597 = param2;
         _SafeStr_9483 = param3;
         _SafeStr_7207 = param4;
         _color = param5;
         _SafeStr_7330 = param6;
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7207 = "_-S1O"
 * @identifier _SafeStr_7330 = "_-S19"
 * @identifier _SafeStr_9483 = "_-X1x"
 * @identifier _SafeStr_10267 = "_-d1p"
 */
