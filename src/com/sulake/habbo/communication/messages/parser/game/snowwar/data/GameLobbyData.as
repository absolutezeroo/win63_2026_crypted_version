package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class GameLobbyData
   {
      
      private var _SafeStr_10027:int;
      
      private var _levelName:String;
      
      private var _SafeStr_6884:int;
      
      private var _SafeStr_7522:int;
      
      private var _numberOfTeams:int;
      
      private var _SafeStr_9994:int;
      
      private var _SafeStr_9987:String;
      
      private var _SafeStr_9162:int;
      
      private var _players:Array;
      
      public function GameLobbyData(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _players = [];
         super();
         _SafeStr_10027 = param1.readInteger();
         _levelName = param1.readString();
         _SafeStr_6884 = param1.readInteger();
         _SafeStr_7522 = param1.readInteger();
         _numberOfTeams = param1.readInteger();
         _SafeStr_9994 = param1.readInteger();
         _SafeStr_9987 = param1.readString();
         _SafeStr_9162 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _players.push(new GameLobbyPlayerData(param1));
            _loc3_++;
         }
      }
      
      public function get gameId() : int
      {
         return _SafeStr_10027;
      }
      
      public function get gameType() : int
      {
         return _SafeStr_6884;
      }
      
      public function get fieldType() : int
      {
         return _SafeStr_7522;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get maximumPlayers() : int
      {
         return _SafeStr_9994;
      }
      
      public function get owningPlayerName() : String
      {
         return _SafeStr_9987;
      }
      
      public function get levelEntryId() : int
      {
         return _SafeStr_9162;
      }
      
      public function get players() : Array
      {
         return _players;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6884 = "_-Y1G"
 * @identifier _SafeStr_7522 = "_-U2z"
 * @identifier _SafeStr_9162 = "_-T2R"
 * @identifier _SafeStr_9987 = "_-Q1o"
 * @identifier _SafeStr_9994 = "_-uI"
 * @identifier _SafeStr_10027 = "_-iT"
 */
