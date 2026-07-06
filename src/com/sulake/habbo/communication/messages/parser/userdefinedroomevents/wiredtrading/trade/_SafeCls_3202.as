package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade
{
   import _SafePkg_2546._SafeCls_3573;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3202 implements IMessageParser
   {
      
      private var _SafeStr_7617:_SafeCls_3573 = new _SafeCls_3573();
      
      private var _canAccept:Boolean;
      
      private var _SafeStr_7590:int;
      
      public function _SafeCls_3202()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7617.flush();
         _canAccept = false;
         _SafeStr_7590 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7617.parse(param1);
         _canAccept = param1.readBoolean();
         _SafeStr_7590 = param1.readInteger();
         return true;
      }
      
      public function get tradingItems() : _SafeCls_3573
      {
         return _SafeStr_7617;
      }
      
      public function get canAccept() : Boolean
      {
         return _canAccept;
      }
      
      public function get extra() : int
      {
         return _SafeStr_7590;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3202 = "_-011"
 * @identifier _SafeCls_3573 = "_-z1l"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_7617 = "_-K2Q"
 */
