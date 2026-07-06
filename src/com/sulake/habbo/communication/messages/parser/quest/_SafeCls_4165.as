package com.sulake.habbo.communication.messages.parser.quest
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4165 implements IMessageParser
   {
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_8154:int;
      
      private var _SafeStr_7828:int;
      
      public function _SafeCls_4165()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4597 = -1;
         _SafeStr_8154 = -1;
         _SafeStr_7828 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4597 = param1.readInteger();
         _SafeStr_8154 = param1.readInteger();
         _SafeStr_7828 = param1.readInteger();
         return true;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get userCount() : int
      {
         return _SafeStr_8154;
      }
      
      public function get userCountGoal() : int
      {
         return _SafeStr_7828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4165 = "_-S2H"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7828 = "_-71q"
 * @identifier _SafeStr_8154 = "_-91V"
 */
