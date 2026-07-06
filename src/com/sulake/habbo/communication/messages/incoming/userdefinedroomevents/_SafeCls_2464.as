package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_2993;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2464 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2464(param1:Function)
      {
         super(param1,_SafeCls_2993);
      }
      
      public function getParser() : _SafeCls_2993
      {
         return this._SafeStr_4545 as _SafeCls_2993;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2464 = "_-th"
 * @identifier _SafeCls_2993 = "_-f1s"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
