package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4068 implements IMessageParser
   {
      
      private var _SafeStr_7612:int;
      
      private var _SafeStr_7861:String;
      
      public function _SafeCls_4068()
      {
         super();
      }
      
      public function get questionId() : int
      {
         return _SafeStr_7612;
      }
      
      public function get answerText() : String
      {
         return _SafeStr_7861;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7612 = -1;
         _SafeStr_7861 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7612 = param1.readInteger();
         _SafeStr_7861 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4068 = "_-21d"
 * @identifier _SafeStr_7612 = "_-V23"
 * @identifier _SafeStr_7861 = "_-BC"
 */
