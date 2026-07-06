package _SafePkg_2742
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3173 implements IMessageComposer
   {
      
      private var _SafeStr_8791:int;
      
      public function _SafeCls_3173(param1:int)
      {
         super();
         _SafeStr_8791 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_8791];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3173 = "_-Fb"
 * @identifier _SafePkg_2742 = "_-iZ"
 * @identifier _SafeStr_8791 = "_-R1A"
 */
