package com.sulake.habbo.room.messages
{
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectAvatarUpdateMessage extends RoomObjectMoveUpdateMessage
   {
      
      private var _SafeStr_9438:int;
      
      private var _SafeStr_9287:Boolean;
      
      private var _SafeStr_8327:Number;
      
      private var _SafeStr_9677:Number;
      
      public function RoomObjectAvatarUpdateMessage(param1:IVector3d, param2:IVector3d, param3:IVector3d, param4:int, param5:Boolean, param6:Number, param7:Number = NaN, param8:* = false, param9:Number = NaN)
      {
         super(param1,param2,param3,param7,false,param8);
         _SafeStr_9438 = param4;
         _SafeStr_9287 = param5;
         _SafeStr_8327 = param6;
         _SafeStr_9677 = param9;
      }
      
      public function get dirHead() : int
      {
         return _SafeStr_9438;
      }
      
      public function get canStandUp() : Boolean
      {
         return _SafeStr_9287;
      }
      
      public function get baseY() : Number
      {
         return _SafeStr_8327;
      }
      
      public function get jumpingPower() : Number
      {
         return _SafeStr_9677;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8327 = "_-T1Z"
 * @identifier _SafeStr_9287 = "_-316"
 * @identifier _SafeStr_9438 = "_-fS"
 * @identifier _SafeStr_9677 = "_-1h"
 */
