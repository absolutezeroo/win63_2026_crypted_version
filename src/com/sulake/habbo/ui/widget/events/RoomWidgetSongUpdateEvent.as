package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetSongUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const SONG_PLAYING_CHANGED:String = "RWSUE_PLAYING_CHANGED";
      
      public static const SONG_DATA_RECEIVED:String = "RWSUE_DATA_RECEIVED";
      
      private var _SafeStr_8191:int;
      
      private var _songName:String;
      
      private var _SafeStr_9126:String;
      
      public function RoomWidgetSongUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_8191 = param2;
         _songName = param3;
         _SafeStr_9126 = param4;
      }
      
      public function get songId() : int
      {
         return _SafeStr_8191;
      }
      
      public function get songName() : String
      {
         return _songName;
      }
      
      public function get songAuthor() : String
      {
         return _SafeStr_9126;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_9126 = "_-11r"
 */
