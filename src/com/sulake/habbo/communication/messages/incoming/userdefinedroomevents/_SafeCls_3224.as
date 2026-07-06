package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3804;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3224 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3224(param1:Function)
      {
         super(param1,_SafeCls_3804);
      }
      
      public function getParser() : _SafeCls_3804
      {
         return this._SafeStr_4545 as _SafeCls_3804;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3224 = "_-B1S"
 * @identifier _SafeCls_3804 = "_-gV"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
