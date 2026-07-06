package com.sulake.habbo.game.snowwar
{
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2602;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_3121;
   
   public class _SafeCls_3122 implements _SafeCls_3121
   {
      
      private var _SafeStr_4646:SynchronizedGameArena;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_3122()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         _SafeStr_4646 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function set gameArena(param1:SynchronizedGameArena) : void
      {
         _SafeStr_4646 = param1;
      }
      
      public function getPulseInterval() : int
      {
         return 50;
      }
      
      public function getNumberOfSubTurns() : int
      {
         return 3;
      }
      
      public function createGameStage() : _SafeCls_2602
      {
         return new _SafeCls_2604();
      }
      
      public function pulse() : void
      {
      }
      
      public function isDeathMatch() : Boolean
      {
         return _SafeStr_4646.numberOfTeams == 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2602 = "_-4S"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeCls_3121 = "_-NH"
 * @identifier _SafeCls_3122 = "_-uy"
 * @identifier _SafeStr_4646 = "_-K1L"
 * @identifier _SafeStr_5769 = "_-P3"
 */
