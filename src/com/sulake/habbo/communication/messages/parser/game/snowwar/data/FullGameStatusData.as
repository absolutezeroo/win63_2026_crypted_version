package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class FullGameStatusData
   {
      
      private var _SafeStr_9448:int;
      
      private var _SafeStr_9909:int;
      
      private var _SafeStr_4750:GameObjectsData;
      
      private var _numberOfTeams:int;
      
      private var _SafeStr_9401:GameStatusData;
      
      public function FullGameStatusData(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function get remainingTimeSeconds() : int
      {
         return _SafeStr_9448;
      }
      
      public function get durationInSeconds() : int
      {
         return _SafeStr_9909;
      }
      
      public function get gameObjects() : GameObjectsData
      {
         return _SafeStr_4750;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get gameStatus() : GameStatusData
      {
         return _SafeStr_9401;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         param1.readInteger();
         _SafeStr_9448 = param1.readInteger();
         _SafeStr_9909 = param1.readInteger();
         _SafeStr_4750 = new GameObjectsData(param1);
         param1.readInteger();
         _numberOfTeams = param1.readInteger();
         _SafeStr_9401 = new GameStatusData(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4750 = "_-S2z"
 * @identifier _SafeStr_9401 = "_-S1y"
 * @identifier _SafeStr_9448 = "_-sT"
 * @identifier _SafeStr_9909 = "_-y3"
 */
