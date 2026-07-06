package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4134 implements IMessageParser
   {
      
      private var _SafeStr_9527:int;
      
      public function _SafeCls_4134()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9527 = param1.readInteger();
         return true;
      }
      
      public function getRequesterRoomId() : int
      {
         return _SafeStr_9527;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4134 = "_-S1A"
 * @identifier _SafeStr_9527 = "_-GP"
 */
