package _SafePkg_2088
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2087 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_2087()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2087 = "_-Z1Q"
 * @identifier _SafePkg_2088 = "_-D2j"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
