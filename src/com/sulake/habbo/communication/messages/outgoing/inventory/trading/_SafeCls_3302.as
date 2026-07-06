package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3302 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3302(param1:Vector.<int>)
      {
         super();
         _SafeStr_4642.push(param1.length);
         for each(var _loc2_ in param1)
         {
            _SafeStr_4642.push(_loc2_);
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3302 = "_-x17"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
