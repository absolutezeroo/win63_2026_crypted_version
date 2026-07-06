package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4214 implements IMessageParser
   {
      
      private static const _SafeStr_10619:int = 0;
      
      private static const _SafeStr_11455:int = 1;
      
      private static const _SafeStr_11542:int = 2;
      
      private var _SafeStr_7114:int = -1;
      
      public function _SafeCls_4214()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7114 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7114 = param1.readInteger();
         return true;
      }
      
      public function get localizationCode() : String
      {
         if(_SafeStr_7114 == 0 || _SafeStr_7114 == 1)
         {
            return "valid";
         }
         return "invalid";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4214 = "_-87"
 * @identifier _SafeStr_7114 = "_-Wc"
 * @identifier _SafeStr_10619 = "_-G28"
 * @identifier _SafeStr_11455 = "_-Q1H"
 * @identifier _SafeStr_11542 = "_-M2F"
 */
