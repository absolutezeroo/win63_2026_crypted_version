package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4132 implements IMessageParser
   {
      
      private var _SafeStr_8971:int = 0;
      
      public function _SafeCls_4132()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8971 = param1.readInteger();
         return true;
      }
      
      public function get endReason() : int
      {
         return _SafeStr_8971;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4132 = "_-G12"
 * @identifier _SafeStr_8971 = "_-d"
 */
