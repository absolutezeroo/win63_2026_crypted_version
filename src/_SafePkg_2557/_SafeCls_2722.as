package _SafePkg_2557
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2722 implements IMessageComposer
   {
      
      private var _SafeStr_5971:int;
      
      public function _SafeCls_2722(param1:int)
      {
         super();
         _SafeStr_5971 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_5971];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2722 = "_-m1L"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_5971 = "_-E11"
 */
