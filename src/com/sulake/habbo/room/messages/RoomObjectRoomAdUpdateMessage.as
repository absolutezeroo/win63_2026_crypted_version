package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import flash.display.BitmapData;
   
   public class RoomObjectRoomAdUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ROOM_AD_ACTIVATE:String = "RORUM_ROOM_AD_ACTIVATE";
      
      public static const ROOM_BILLBOARD_IMAGE_LOADED:String = "RORUM_ROOM_BILLBOARD_IMAGE_LOADED";
      
      public static const ROOM_BILLBOARD_LOADING_FAILED:String = "RORUM_ROOM_BILLBOARD_IMAGE_LOADING_FAILED";
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_5171:String;
      
      private var _SafeStr_8292:String;
      
      private var _SafeStr_4841:int;
      
      private var _bitmapData:BitmapData;
      
      public function RoomObjectRoomAdUpdateMessage(param1:String, param2:String, param3:String, param4:int = -1, param5:BitmapData = null)
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _SafeStr_5171 = param2;
         _SafeStr_8292 = param3;
         _SafeStr_4841 = param4;
         _bitmapData = param5;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get asset() : String
      {
         return _SafeStr_5171;
      }
      
      public function get clickUrl() : String
      {
         return _SafeStr_8292;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5171 = "_-aU"
 * @identifier _SafeStr_8292 = "_-Iu"
 */
