package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3617 implements IMessageParser
   {
      
      private var _SafeStr_4727:TradeRequirement;
      
      private var _SafeStr_8080:Boolean;
      
      private var _SafeStr_7957:Boolean;
      
      private var _SafeStr_8329:int;
      
      public function _SafeCls_3617()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4727 = null;
         _SafeStr_8080 = false;
         _SafeStr_7957 = false;
         _SafeStr_8329 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4727 = new TradeRequirement(param1);
         _SafeStr_8080 = param1.readBoolean();
         _SafeStr_7957 = param1.readBoolean();
         _SafeStr_8329 = param1.readInteger();
         return true;
      }
      
      public function get requirement() : TradeRequirement
      {
         return _SafeStr_4727;
      }
      
      public function get showRequirementsImmediate() : Boolean
      {
         return _SafeStr_8080;
      }
      
      public function get overridePreviousTrade() : Boolean
      {
         return _SafeStr_7957;
      }
      
      public function get timeoutSeconds() : int
      {
         return _SafeStr_8329;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3617 = "_-o14"
 * @identifier _SafeStr_4727 = "_-xa"
 * @identifier _SafeStr_7957 = "_-P1C"
 * @identifier _SafeStr_8080 = "_-O2u"
 * @identifier _SafeStr_8329 = "_-V1E"
 */
