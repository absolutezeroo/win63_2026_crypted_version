package com.sulake.habbo.inventory.trading.namescam
{
   public class TradingNameScamDetectionResult
   {
      
      public static const NO_MATCHES:TradingNameScamDetectionResult = new TradingNameScamDetectionResult(null,null);
      
      private var _similarInRoom:Array;
      
      private var _SafeStr_8678:Array;
      
      public function TradingNameScamDetectionResult(param1:Array, param2:Array)
      {
         super();
         _similarInRoom = param1 != null ? param1.slice() : [];
         _SafeStr_8678 = param2 != null ? param2.slice() : [];
      }
      
      public function get nameScamDetected() : Boolean
      {
         return _similarInRoom.length > 0 || _SafeStr_8678.length > 0;
      }
      
      public function get similarInRoom() : Array
      {
         return _similarInRoom.slice();
      }
      
      public function get similarInFriends() : Array
      {
         return _SafeStr_8678.slice();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8678 = "_-m1A"
 */
