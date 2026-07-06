package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4129 implements IMessageParser
   {
      
      public static var _SafeStr_10258:int = 0;
      
      public static var _SafeStr_8683:int = 1;
      
      public static var _SafeStr_11089:int = 2;
      
      private var _SafeStr_7919:int;
      
      public function _SafeCls_4129()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7919 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7919 = param1.readShort();
         return true;
      }
      
      public function get mintResult() : int
      {
         return _SafeStr_7919;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4129 = "_-Z15"
 * @identifier _SafeStr_7919 = "_-12l"
 * @identifier _SafeStr_8683 = "_-t1w"
 * @identifier _SafeStr_10258 = "_-HE"
 * @identifier _SafeStr_11089 = "_-51f"
 */
