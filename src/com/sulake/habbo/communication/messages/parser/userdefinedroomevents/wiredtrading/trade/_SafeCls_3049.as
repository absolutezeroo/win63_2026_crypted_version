package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3049 implements IMessageParser
   {
      
      private var _SafeStr_8140:int;
      
      public function _SafeCls_3049()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8140 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8140 = param1.readInteger();
         return true;
      }
      
      public function get tradeTransactionNotificationId() : int
      {
         return _SafeStr_8140;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3049 = "_-X10"
 * @identifier _SafeStr_8140 = "_-32q"
 */
