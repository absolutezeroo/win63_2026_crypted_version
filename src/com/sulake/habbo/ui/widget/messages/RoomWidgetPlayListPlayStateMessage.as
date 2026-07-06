package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetPlayListPlayStateMessage extends RoomWidgetMessage
   {
      
      public static const TOGGLE_PLAY_PAUSE:String = "RWPLPS_TOGGLE_PLAY_PAUSE";
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_6812:int;
      
      public function RoomWidgetPlayListPlayStateMessage(param1:String, param2:int, param3:int = -1)
      {
         super(param1);
         _SafeStr_6628 = param2;
         _SafeStr_6812 = param3;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get position() : int
      {
         return _SafeStr_6812;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_6812 = "_-Jo"
 */
