package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectHeightUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_4970:Number;
      
      public function RoomObjectHeightUpdateMessage(param1:IVector3d, param2:IVector3d, param3:Number)
      {
         super(param1,param2);
         _SafeStr_4970 = param3;
      }
      
      public function get height() : Number
      {
         return _SafeStr_4970;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4970 = "_-12n"
 */
