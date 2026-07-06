package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3421 implements IMessageParser
   {
      
      private var _SafeStr_6204:*;
      
      public function _SafeCls_3421()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6204 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6204 = param1.readShort();
         return true;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_6204 == 0;
      }
      
      public function get fail() : Boolean
      {
         return _SafeStr_6204 == 1;
      }
      
      public function get notInStarDustWallet() : Boolean
      {
         return _SafeStr_6204 == 2;
      }
      
      public function get resultCode() : *
      {
         return _SafeStr_6204;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3421 = "_-Vs"
 * @identifier _SafeStr_6204 = "_-XO"
 */
