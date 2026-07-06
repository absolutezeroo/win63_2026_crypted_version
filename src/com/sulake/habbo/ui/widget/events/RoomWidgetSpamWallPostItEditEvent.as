package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetSpamWallPostItEditEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10774:String = "RWSWPUE_OPEN_EDITOR";
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_5184:String;
      
      private var _SafeStr_6938:String;
      
      public function RoomWidgetSpamWallPostItEditEvent(param1:String, param2:int, param3:String, param4:String, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_4841 = param2;
         _SafeStr_5184 = param3;
         _SafeStr_6938 = param4;
      }
      
      public function get location() : String
      {
         return _SafeStr_5184;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get objectType() : String
      {
         return _SafeStr_6938;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_6938 = "_-a1k"
 * @identifier _SafeStr_10774 = "_-vs"
 */
