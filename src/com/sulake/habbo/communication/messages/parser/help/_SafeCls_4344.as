package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4344 implements IMessageParser
   {
      
      private var _SafeStr_8273:int;
      
      public function _SafeCls_4344()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8273 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8273 = param1.readInteger();
         return true;
      }
      
      public function get acceptanceTimeout() : int
      {
         return _SafeStr_8273;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4344 = "_-Hk"
 * @identifier _SafeStr_8273 = "_-42i"
 */
