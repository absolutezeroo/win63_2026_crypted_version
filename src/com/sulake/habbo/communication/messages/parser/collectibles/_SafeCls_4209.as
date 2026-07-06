package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4209 implements IMessageParser
   {
      
      private var _SafeStr_8177:int = 0;
      
      public function _SafeCls_4209()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8177 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8177 = param1.readInteger();
         return true;
      }
      
      public function get totalTokens() : int
      {
         return _SafeStr_8177;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4209 = "_-e1H"
 * @identifier _SafeStr_8177 = "_-N2x"
 */
