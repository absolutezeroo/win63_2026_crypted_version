package _SafePkg_2176
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2653 implements IMessageComposer
   {
      
      private var _SafeStr_4872:int = 0;
      
      public function _SafeCls_2653(param1:int)
      {
         super();
         _SafeStr_4872 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4872];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2653 = "_-es"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4872 = "_-fR"
 */
