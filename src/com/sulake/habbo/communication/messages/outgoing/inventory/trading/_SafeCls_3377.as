package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3377 implements IMessageComposer
   {
      
      private var _SafeStr_9675:int;
      
      public function _SafeCls_3377(param1:int)
      {
         super();
         _SafeStr_9675 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9675];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3377 = "_-jk"
 * @identifier _SafeStr_9675 = "_-118"
 */
