package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3750 implements IMessageParser
   {
      
      private var _SafeStr_8869:int;
      
      private var _SafeStr_5572:String;
      
      public function _SafeCls_3750()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8869 = param1.readInteger();
         _SafeStr_5572 = param1.readString();
         return true;
      }
      
      public function get closeReason() : int
      {
         return _SafeStr_8869;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_5572;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3750 = "_-XL"
 * @identifier _SafeStr_5572 = "_-X2t"
 * @identifier _SafeStr_8869 = "_-s1O"
 */
