package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3713 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3713(param1:Boolean)
      {
         super();
         _SafeStr_4642.push(param1);
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3713 = "_-K1P"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
