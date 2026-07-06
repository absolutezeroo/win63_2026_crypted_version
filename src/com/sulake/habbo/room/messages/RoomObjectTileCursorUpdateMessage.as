package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomObjectTileCursorUpdateMessage extends RoomObjectUpdateMessage
   {
      
      private var _SafeStr_4970:Number;
      
      private var _SafeStr_9477:String;
      
      private var _SafeStr_5208:Boolean;
      
      private var _SafeStr_9986:Boolean;
      
      public function RoomObjectTileCursorUpdateMessage(param1:Vector3d, param2:Number, param3:Boolean, param4:String, param5:Boolean = false)
      {
         super(param1,null);
         _SafeStr_4970 = param2;
         _SafeStr_5208 = param3;
         _SafeStr_9477 = param4;
         _SafeStr_9986 = param5;
      }
      
      public function get height() : Number
      {
         return _SafeStr_4970;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function get sourceEventId() : String
      {
         return _SafeStr_9477;
      }
      
      public function get toggleVisibility() : Boolean
      {
         return _SafeStr_9986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_9477 = "_-rI"
 * @identifier _SafeStr_9986 = "_-L2L"
 */
