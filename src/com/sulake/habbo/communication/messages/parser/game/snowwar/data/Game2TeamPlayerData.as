package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2TeamPlayerData
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_5404:int;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_9171:Game2PlayerStatsData;
      
      private var _SafeStr_9381:int;
      
      private var _SafeStr_7719:Boolean;
      
      public function Game2TeamPlayerData(param1:int, param2:IMessageDataWrapper)
      {
         super();
         _SafeStr_9381 = param1;
         _userName = param2.readString();
         _SafeStr_5971 = param2.readInteger();
         _SafeStr_5551 = param2.readString();
         _SafeStr_4645 = param2.readString();
         _SafeStr_5404 = param2.readInteger();
         _SafeStr_9171 = new Game2PlayerStatsData(param2);
         _SafeStr_7719 = false;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get playerStats() : Game2PlayerStatsData
      {
         return _SafeStr_9171;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_9381;
      }
      
      public function get willRejoin() : Boolean
      {
         return _SafeStr_7719;
      }
      
      public function set willRejoin(param1:Boolean) : void
      {
         _SafeStr_7719 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7719 = "_-k1y"
 * @identifier _SafeStr_9171 = "_-q1"
 * @identifier _SafeStr_9381 = "_-L2J"
 */
