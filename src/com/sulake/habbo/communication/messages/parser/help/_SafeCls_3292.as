package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3292 implements IMessageParser
   {
      
      private var _SafeStr_9379:String;
      
      public function _SafeCls_3292()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9379 = param1.readString();
         return true;
      }
      
      public function get infoUrl() : String
      {
         return _SafeStr_9379;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3292 = "_-K1t"
 * @identifier _SafeStr_9379 = "_-u1r"
 */
