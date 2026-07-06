package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2TeamScoreData
   {
      
      private var _SafeStr_5404:int;
      
      private var _SafeStr_8463:int;
      
      private var _players:Array;
      
      public function Game2TeamScoreData(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_8463 = param1.readInteger();
         _SafeStr_5404 = param1.readInteger();
         _players = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _players.push(new Game2TeamPlayerData(_SafeStr_8463,param1));
            _loc3_++;
         }
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get teamReference() : int
      {
         return _SafeStr_8463;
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
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_8463 = "_-m1G"
 */
