package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3242;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3832 extends MessageEvent implements IMessageEvent
   {
      
      public static const _SafeStr_11733:int = 6;
      
      public static const _SafeStr_10529:int = 7;
      
      public function _SafeCls_3832(param1:Function)
      {
         super(param1,_SafeCls_3242);
      }
      
      public function getParser() : _SafeCls_3242
      {
         return this._SafeStr_4545 as _SafeCls_3242;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3242 = "_-Td"
 * @identifier _SafeCls_3832 = "_-w1s"
 * @identifier _SafeStr_4545 = "_-F2O"
 * @identifier _SafeStr_10529 = "_-V1G"
 * @identifier _SafeStr_11733 = "_-H2S"
 */
