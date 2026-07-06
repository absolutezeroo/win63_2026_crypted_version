package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_4345;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2509 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2509(param1:Function)
      {
         super(param1,_SafeCls_4345);
      }
      
      public function get encryptedPublicKey() : String
      {
         return (this._SafeStr_4545 as _SafeCls_4345).encryptedPublicKey;
      }
      
      public function get serverClientEncryption() : Boolean
      {
         return (this._SafeStr_4545 as _SafeCls_4345).serverClientEncryption;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2509 = "_-aZ"
 * @identifier _SafeCls_4345 = "_-M2j"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
