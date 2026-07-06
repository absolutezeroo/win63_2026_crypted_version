package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4024 implements IMessageParser
   {
      
      private var _chatMessage:String;
      
      private var _SafeStr_5658:int;
      
      public function _SafeCls_4024()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _chatMessage = param1.readString();
         _SafeStr_5658 = param1.readInteger();
         return true;
      }
      
      public function get chatMessage() : String
      {
         return _chatMessage;
      }
      
      public function get senderId() : int
      {
         return _SafeStr_5658;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4024 = "_-f1K"
 * @identifier _SafeStr_5658 = "_-E1q"
 */
