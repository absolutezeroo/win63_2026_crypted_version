package _SafePkg_2421
{
   import _SafePkg_4164._SafeCls_4343;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3733 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3733(param1:Function)
      {
         super(param1,_SafeCls_4343);
      }
      
      public function getParser() : _SafeCls_4343
      {
         return this._SafeStr_4545 as _SafeCls_4343;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3733 = "_-42z"
 * @identifier _SafeCls_4343 = "_-AX"
 * @identifier _SafePkg_2421 = "_-K2b"
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
