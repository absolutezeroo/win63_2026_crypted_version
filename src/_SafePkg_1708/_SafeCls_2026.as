package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_3002;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2026 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2026(param1:Function)
      {
         super(param1,_SafeCls_3002);
      }
      
      public function get suggestedLoginActions() : Array
      {
         return (this._SafeStr_4545 as _SafeCls_3002).suggestedLoginActions;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2026 = "_-j1W"
 * @identifier _SafeCls_3002 = "_-W23"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
