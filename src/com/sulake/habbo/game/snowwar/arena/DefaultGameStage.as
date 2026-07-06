package com.sulake.habbo.game.snowwar.arena
{
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLevelData;
   
   public class DefaultGameStage implements _SafeCls_2602
   {
      
      protected var _SafeStr_4646:SynchronizedGameArena;
      
      protected var _SafeStr_7809:GameLevelData;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function DefaultGameStage()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         _SafeStr_4646 = null;
         _SafeStr_7809 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function initialize(param1:SynchronizedGameArena, param2:GameLevelData) : void
      {
         _SafeStr_4646 = param1;
         _SafeStr_7809 = param2;
      }
      
      public function get gameArena() : SynchronizedGameArena
      {
         return _SafeStr_4646;
      }
      
      public function get gameLevelData() : GameLevelData
      {
         return _SafeStr_7809;
      }
      
      public function get roomType() : String
      {
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2602 = "_-4S"
 * @identifier _SafeStr_4646 = "_-K1L"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7809 = "_-G1y"
 */
