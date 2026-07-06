package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3163;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3130 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3130(param1:Function)
      {
         super(param1,_SafeCls_3163);
      }
      
      public function getParser() : _SafeCls_3163
      {
         return this._SafeStr_4545 as _SafeCls_3163;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3130 = "_-52"
 * @identifier _SafeCls_3163 = "_-5j"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
