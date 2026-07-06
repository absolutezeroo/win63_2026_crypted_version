package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetLetUserInMessage extends RoomWidgetMessage
   {
      
      public static const LET_USER_IN:String = "RWLUIM_LET_USER_IN";
      
      private var _userName:String;
      
      private var _SafeStr_9128:Boolean;
      
      public function RoomWidgetLetUserInMessage(param1:String, param2:Boolean)
      {
         super("RWLUIM_LET_USER_IN");
         _userName = param1;
         _SafeStr_9128 = param2;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get canEnter() : Boolean
      {
         return _SafeStr_9128;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9128 = "_-Qz"
 */
