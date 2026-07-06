package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3496;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3319 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3319(param1:Function)
      {
         super(param1,_SafeCls_3496);
      }
      
      public function getParser() : _SafeCls_3496
      {
         return this._SafeStr_4545 as _SafeCls_3496;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3319 = "_-M2L"
 * @identifier _SafeCls_3496 = "_-SJ"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
