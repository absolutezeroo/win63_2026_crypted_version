package com.sulake.habbo.room.messages
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectDataUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_4556:IStuffData = null;
      
      private var _SafeStr_7590:Number = NaN;
      
      public function RoomObjectDataUpdateMessage(param1:int, param2:IStuffData, param3:Number = NaN)
      {
         super(null,null);
         _SafeStr_4597 = param1;
         _SafeStr_4556 = param2;
         _SafeStr_7590 = param3;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_4556;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_7590;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7590 = "_-h1q"
 */
