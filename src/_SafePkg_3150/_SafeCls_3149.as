package _SafePkg_3150
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3149 implements IMessageComposer
   {
      
      private var _SafeStr_7875:String;
      
      public function _SafeCls_3149(param1:String)
      {
         super();
         _SafeStr_7875 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7875];
      }
      
      public function dispose() : void
      {
         _SafeStr_7875 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3149 = "_-N2f"
 * @identifier _SafePkg_3150 = "_-H2C"
 * @identifier _SafeStr_7875 = "_-Z1V"
 */
