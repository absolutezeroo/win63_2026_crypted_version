package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetDimmerChangeStateMessage extends RoomWidgetMessage
   {
      
      public static const CHANGE_STATE:String = "RWCDSM_CHANGE_STATE";
      
      private var _SafeStr_4841:int;
      
      public function RoomWidgetDimmerChangeStateMessage(param1:int)
      {
         super("RWCDSM_CHANGE_STATE");
         _SafeStr_4841 = param1;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 */
