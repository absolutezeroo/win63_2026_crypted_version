package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectFurniIconUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const BADGE_LOADED:String = "ROFIUM_FURNI_ICON_LOADED";
      
      private var _SafeStr_9355:Boolean;
      
      private var _SafeStr_8605:int;
      
      private var _SafeStr_7590:String;
      
      private var _assetName:String;
      
      public function RoomObjectFurniIconUpdateMessage(param1:String, param2:Boolean, param3:int, param4:String)
      {
         super(null,null);
         _assetName = param1;
         _SafeStr_9355 = param2;
         _SafeStr_8605 = param3;
         _SafeStr_7590 = param4;
      }
      
      public function get assetName() : String
      {
         return _assetName;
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
 */
