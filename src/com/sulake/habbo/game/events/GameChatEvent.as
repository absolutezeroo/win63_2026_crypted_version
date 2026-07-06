package com.sulake.habbo.game.events
{
   import flash.events.Event;
   
   public class GameChatEvent extends Event
   {
      
      public static const GAME_CHAT:String = "gce_game_chat";
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_5626:String;
      
      private var _SafeStr_9376:int;
      
      private var _color:uint;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _name:String;
      
      private var _SafeStr_9381:int;
      
      private var _SafeStr_6228:Boolean;
      
      public function GameChatEvent(param1:String, param2:int, param3:String, param4:int, param5:uint, param6:String, param7:String, param8:String, param9:int, param10:Boolean, param11:Boolean = false, param12:Boolean = false)
      {
         super(param1,param11,param12);
         _SafeStr_5971 = param2;
         _SafeStr_5626 = param3;
         _SafeStr_9376 = param4;
         _color = param5;
         _SafeStr_5551 = param6;
         _SafeStr_4645 = param7;
         _name = param8;
         _SafeStr_9381 = param9;
         _SafeStr_6228 = param10;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function get locX() : int
      {
         return _SafeStr_9376;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_9381;
      }
      
      public function get notify() : Boolean
      {
         return _SafeStr_6228;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6228 = "_-E1C"
 * @identifier _SafeStr_9376 = "_-Y2J"
 * @identifier _SafeStr_9381 = "_-L2J"
 */
