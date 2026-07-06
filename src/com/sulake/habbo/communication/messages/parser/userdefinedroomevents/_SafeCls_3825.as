package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3528;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3825 implements IMessageParser
   {
      
      private var _SafeStr_7558:_SafeCls_3528;
      
      public function _SafeCls_3825()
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
         _SafeStr_7558 = new _SafeCls_3528(param1);
         return true;
      }
      
      public function get def() : _SafeCls_3528
      {
         return _SafeStr_7558;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3528 = "_-B2N"
 * @identifier _SafeCls_3825 = "_-K1C"
 * @identifier _SafeStr_7558 = "_-t1v"
 */
