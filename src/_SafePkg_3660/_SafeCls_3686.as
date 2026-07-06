package _SafePkg_3660
{
   import _SafePkg_4148._SafeCls_4169;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3686 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3686(param1:Function)
      {
         super(param1,_SafeCls_4169);
      }
      
      public function getParser() : _SafeCls_4169
      {
         return _SafeStr_4545 as _SafeCls_4169;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3686 = "_-W20"
 * @identifier _SafeCls_4169 = "_-L21"
 * @identifier _SafePkg_3660 = "_-71K"
 * @identifier _SafePkg_4148 = "_-am"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
