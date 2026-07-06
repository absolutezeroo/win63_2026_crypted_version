package com.sulake.habbo.inventory.trading.namescam
{
   public class TradingNameScamWarningData
   {
      
      private var _SafeStr_10014:int;
      
      private var _tradedUserName:String;
      
      private var _SafeStr_9830:String;
      
      private var _similarInRoom:Array;
      
      private var _SafeStr_8678:Array;
      
      public function TradingNameScamWarningData(param1:int, param2:String, param3:String, param4:Array, param5:Array)
      {
         super();
         _SafeStr_10014 = param1;
         _tradedUserName = param2 ?? "";
         _SafeStr_9830 = param3 ?? "";
         _similarInRoom = param4 != null ? param4.slice() : [];
         _SafeStr_8678 = param5 != null ? param5.slice() : [];
      }
      
      public function get tradedUserId() : int
      {
         return _SafeStr_10014;
      }
      
      public function get tradedUserName() : String
      {
         return _tradedUserName;
      }
      
      public function get tradedUserFigure() : String
      {
         return _SafeStr_9830;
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
 * @identifier _SafeStr_9830 = "_-e"
 * @identifier _SafeStr_10014 = "_-fN"
 */
