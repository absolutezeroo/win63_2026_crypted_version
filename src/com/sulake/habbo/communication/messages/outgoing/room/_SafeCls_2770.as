package com.sulake.habbo.communication.messages.outgoing.room
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2770 implements IMessageComposer
   {
      
      private var _SafeStr_9513:int;
      
      public function _SafeCls_2770(param1:int)
      {
         super();
         _SafeStr_9513 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9513];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2770 = "_-Bc"
 * @identifier _SafeStr_9513 = "_-Jb"
 */
