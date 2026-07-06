package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3324;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2398 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2398(param1:Function)
      {
         super(param1,_SafeCls_3324);
      }
      
      public function getParser() : _SafeCls_3324
      {
         return this._SafeStr_4545 as _SafeCls_3324;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2398 = "_-3k"
 * @identifier _SafeCls_3324 = "_-of"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
