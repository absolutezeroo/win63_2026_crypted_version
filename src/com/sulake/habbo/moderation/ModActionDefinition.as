package com.sulake.habbo.moderation
{
   public class ModActionDefinition
   {
      
      public static const ALERT:int = 1;
      
      public static const MUTE:int = 2;
      
      public static const BAN:int = 3;
      
      public static const KICK:int = 4;
      
      public static const TRADING_LOCK:int = 5;
      
      public static const MESSAGE:int = 6;
      
      private var _SafeStr_9729:int;
      
      private var _name:String;
      
      private var _SafeStr_7459:int;
      
      private var _SafeStr_9567:int;
      
      private var _actionLengthHours:int;
      
      public function ModActionDefinition(param1:int, param2:String, param3:int, param4:int, param5:int)
      {
         super();
         _SafeStr_9729 = param1;
         _name = param2;
         _SafeStr_7459 = param3;
         _SafeStr_9567 = param4;
         _actionLengthHours = param5;
      }
      
      public function get actionId() : int
      {
         return _SafeStr_9729;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get actionType() : int
      {
         return _SafeStr_7459;
      }
      
      public function get sanctionTypeId() : int
      {
         return _SafeStr_9567;
      }
      
      public function get actionLengthHours() : int
      {
         return _actionLengthHours;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7459 = "_-Z20"
 * @identifier _SafeStr_9567 = "_-Z1l"
 * @identifier _SafeStr_9729 = "_-MI"
 */
