package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1841 implements IMessageParser
   {
      
      private var _SafeStr_7600:int = 0;
      
      public function _SafeCls_1841()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7600 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7600 = param1.readInteger();
         return true;
      }
      
      public function get emeraldBalance() : int
      {
         return _SafeStr_7600;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1841 = "_-rg"
 * @identifier _SafeStr_7600 = "_-Z2u"
 */
