package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2900 implements IMessageComposer
   {
      
      private var _SafeStr_9329:int;
      
      public function _SafeCls_2900(param1:int)
      {
         super();
         _SafeStr_9329 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9329];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2900 = "_-Pk"
 * @identifier _SafeStr_9329 = "_-S1T"
 */
