package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2862 implements IMessageParser
   {
      
      private var _SafeStr_7672:int;
      
      private var _SafeStr_5572:String;
      
      public function _SafeCls_2862()
      {
         super();
      }
      
      public function get resultType() : int
      {
         return _SafeStr_7672;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_5572;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7672 = -1;
         _SafeStr_5572 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7672 = param1.readInteger();
         _SafeStr_5572 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2862 = "_-Y1U"
 * @identifier _SafeStr_5572 = "_-X2t"
 * @identifier _SafeStr_7672 = "_-6H"
 */
