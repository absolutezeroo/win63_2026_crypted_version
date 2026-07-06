package _SafePkg_2395
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2394 implements IMessageComposer
   {
      
      private var _SafeStr_8833:int;
      
      public function _SafeCls_2394(param1:int)
      {
         super();
         _SafeStr_8833 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_8833];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2394 = "_-m1m"
 * @identifier _SafePkg_2395 = "_-R1L"
 * @identifier _SafeStr_8833 = "_-u1M"
 */
