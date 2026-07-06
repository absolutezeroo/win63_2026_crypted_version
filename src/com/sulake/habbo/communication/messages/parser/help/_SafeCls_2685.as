package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2685 implements IMessageParser
   {
      
      private var _SafeStr_5626:String;
      
      public function _SafeCls_2685()
      {
         super();
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5626 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5626 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2685 = "_-I2s"
 * @identifier _SafeStr_5626 = "_-oI"
 */
