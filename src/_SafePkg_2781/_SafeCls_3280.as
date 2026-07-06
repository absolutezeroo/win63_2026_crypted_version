package _SafePkg_2781
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3280 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3280()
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
 * @identifier _SafeCls_3280 = "_-X15"
 * @identifier _SafePkg_2781 = "_-I13"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
