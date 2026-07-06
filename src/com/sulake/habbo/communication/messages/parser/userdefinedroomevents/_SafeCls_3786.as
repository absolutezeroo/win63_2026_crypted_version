package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3155;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3786 implements IMessageParser
   {
      
      private var _SafeStr_7558:_SafeCls_3155;
      
      public function _SafeCls_3786()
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
         _SafeStr_7558 = new _SafeCls_3155(param1);
         return true;
      }
      
      public function get def() : _SafeCls_3155
      {
         return _SafeStr_7558;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3155 = "_-ss"
 * @identifier _SafeCls_3786 = "_-sk"
 * @identifier _SafeStr_7558 = "_-t1v"
 */
