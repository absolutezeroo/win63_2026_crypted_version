package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_4051;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3744 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3744(param1:Function)
      {
         super(param1,_SafeCls_4051);
      }
      
      public function getParser() : _SafeCls_4051
      {
         return this._SafeStr_4545 as _SafeCls_4051;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3744 = "_-y1L"
 * @identifier _SafeCls_4051 = "_-V2e"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
