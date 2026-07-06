package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2PlayerStatsData
   {
      
      private var _SafeStr_5404:int;
      
      private var _SafeStr_9728:int;
      
      private var _SafeStr_8882:int;
      
      private var _SafeStr_9529:int;
      
      private var _SafeStr_10017:int;
      
      private var _SafeStr_9939:int;
      
      private var _SafeStr_9764:int;
      
      private var _SafeStr_8818:int;
      
      private var _SafeStr_8860:int;
      
      private var _SafeStr_9253:int;
      
      public function Game2PlayerStatsData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5404 = param1.readInteger();
         _SafeStr_9728 = param1.readInteger();
         _SafeStr_8882 = param1.readInteger();
         _SafeStr_9529 = param1.readInteger();
         _SafeStr_10017 = param1.readInteger();
         _SafeStr_9939 = param1.readInteger();
         _SafeStr_9764 = param1.readInteger();
         _SafeStr_8818 = param1.readInteger();
         _SafeStr_8860 = param1.readInteger();
         _SafeStr_9253 = param1.readInteger();
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get kills() : int
      {
         return _SafeStr_9728;
      }
      
      public function get deaths() : int
      {
         return _SafeStr_8882;
      }
      
      public function get snowballHits() : int
      {
         return _SafeStr_9529;
      }
      
      public function get snowballHitsTaken() : int
      {
         return _SafeStr_10017;
      }
      
      public function get snowballsThrown() : int
      {
         return _SafeStr_9939;
      }
      
      public function get snowballsCreated() : int
      {
         return _SafeStr_9764;
      }
      
      public function get snowballsFromMachine() : int
      {
         return _SafeStr_8818;
      }
      
      public function get friendlyHits() : int
      {
         return _SafeStr_8860;
      }
      
      public function get friendlyKills() : int
      {
         return _SafeStr_9253;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_8818 = "_-mj"
 * @identifier _SafeStr_8860 = "_-H1e"
 * @identifier _SafeStr_8882 = "_-t1J"
 * @identifier _SafeStr_9253 = "_-F1l"
 * @identifier _SafeStr_9529 = "_-N1p"
 * @identifier _SafeStr_9728 = "_-D2E"
 * @identifier _SafeStr_9764 = "_-1t"
 * @identifier _SafeStr_9939 = "_-WX"
 * @identifier _SafeStr_10017 = "_-E1O"
 */
