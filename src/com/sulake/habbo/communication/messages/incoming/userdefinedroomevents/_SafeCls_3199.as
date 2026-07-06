package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_2705;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3199 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3199(param1:Function)
      {
         super(param1,_SafeCls_2705);
      }
      
      public function getParser() : _SafeCls_2705
      {
         return this._SafeStr_4545 as _SafeCls_2705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2705 = "_-U28"
 * @identifier _SafeCls_3199 = "_-OG"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
