package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3523;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3728 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3728(param1:Function)
      {
         super(param1,_SafeCls_3523);
      }
      
      public function getParser() : _SafeCls_3523
      {
         return this._SafeStr_4545 as _SafeCls_3523;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3523 = "_-D2T"
 * @identifier _SafeCls_3728 = "_-A2J"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
