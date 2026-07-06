package _SafePkg_1712
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IPreEncryptionMessage;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3373 implements IMessageComposer, IPreEncryptionMessage
   {
      
      private var _publicKey:String;
      
      public function _SafeCls_3373(param1:String)
      {
         super();
         _publicKey = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_publicKey];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3373 = "_-k1Z"
 * @identifier _SafePkg_1712 = "_-kO"
 */
