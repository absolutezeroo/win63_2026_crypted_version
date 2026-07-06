package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2GameResult
   {
      
      public static const _SafeStr_10525:int = 0;
      
      public static const _SafeStr_11172:int = 1;
      
      public static const _SafeStr_10602:int = 2;
      
      private var _SafeStr_9091:Boolean;
      
      private var _SafeStr_7672:int;
      
      private var _SafeStr_9315:int;
      
      public function Game2GameResult(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9091 = param1.readBoolean();
         _SafeStr_7672 = param1.readInteger();
         _SafeStr_9315 = param1.readInteger();
      }
      
      public function get isDeathMatch() : Boolean
      {
         return _SafeStr_9091;
      }
      
      public function get resultType() : int
      {
         return _SafeStr_7672;
      }
      
      public function get winnerId() : int
      {
         return _SafeStr_9315;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7672 = "_-6H"
 * @identifier _SafeStr_9091 = "_-w14"
 * @identifier _SafeStr_9315 = "_-Dl"
 * @identifier _SafeStr_10525 = "_-M2A"
 * @identifier _SafeStr_10602 = "_-r1R"
 * @identifier _SafeStr_11172 = "_-o1e"
 */
