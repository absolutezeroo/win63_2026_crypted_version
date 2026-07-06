package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4283 implements IMessageParser
   {
      
      private var _SafeStr_5131:Boolean;
      
      public function _SafeCls_4283()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5131 = param1.readBoolean();
         return true;
      }
      
      public function get isTyping() : Boolean
      {
         return _SafeStr_5131;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4283 = "_-42n"
 * @identifier _SafeStr_5131 = "_-Q1g"
 */
