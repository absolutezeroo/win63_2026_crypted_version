package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2SnowWarGameStats
   {
      
      private var _SafeStr_9425:int;
      
      private var _SafeStr_9114:int;
      
      public function Game2SnowWarGameStats(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9425 = param1.readInteger();
         _SafeStr_9114 = param1.readInteger();
      }
      
      public function get playerWithMostKills() : int
      {
         return _SafeStr_9425;
      }
      
      public function get playerWithMostHits() : int
      {
         return _SafeStr_9114;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9114 = "_-Y1x"
 * @identifier _SafeStr_9425 = "_-50"
 */
