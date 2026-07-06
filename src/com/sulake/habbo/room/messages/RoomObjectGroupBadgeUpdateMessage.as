package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectGroupBadgeUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const BADGE_LOADED:String = "ROGBUM_BADGE_LOADED";
      
      private var _SafeStr_5053:String;
      
      private var _assetName:String;
      
      public function RoomObjectGroupBadgeUpdateMessage(param1:String, param2:String)
      {
         super(null,null);
         _SafeStr_5053 = param1;
         _assetName = param2;
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5053 = "_-oP"
 */
