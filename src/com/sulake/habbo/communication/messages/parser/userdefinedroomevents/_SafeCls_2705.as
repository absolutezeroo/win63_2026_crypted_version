package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3390;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2705 implements IMessageParser
   {
      
      private var _SafeStr_7558:_SafeCls_3390;
      
      public function _SafeCls_2705()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7558 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7558 = new _SafeCls_3390(param1);
         return true;
      }
      
      public function get def() : _SafeCls_3390
      {
         return _SafeStr_7558;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2705 = "_-U28"
 * @identifier _SafeCls_3390 = "_-l1i"
 * @identifier _SafeStr_7558 = "_-t1v"
 */
