package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_4434;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3650 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3650(param1:Function)
      {
         super(param1,_SafeCls_4434);
      }
      
      public function get encryptedPrime() : String
      {
         return (this._SafeStr_4545 as _SafeCls_4434).encryptedPrime;
      }
      
      public function get encryptedGenerator() : String
      {
         return (this._SafeStr_4545 as _SafeCls_4434).encryptedGenerator;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3650 = "_-11x"
 * @identifier _SafeCls_4434 = "_-no"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
