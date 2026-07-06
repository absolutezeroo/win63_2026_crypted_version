package _SafePkg_2395
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3712 implements IMessageComposer
   {
      
      private var _SafeStr_6120:int;
      
      public function _SafeCls_3712(param1:int)
      {
         super();
         _SafeStr_6120 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6120];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3712 = "_-C2B"
 * @identifier _SafePkg_2395 = "_-R1L"
 * @identifier _SafeStr_6120 = "_-75"
 */
