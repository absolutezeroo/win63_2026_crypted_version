package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2241 implements IMessageParser
   {
      
      public static var _SafeStr_8683:int = 0;
      
      public static var _SafeStr_10258:int = 1;
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_2241()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readShort();
         return true;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2241 = "_-2l"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_8683 = "_-t1w"
 * @identifier _SafeStr_10258 = "_-HE"
 */
