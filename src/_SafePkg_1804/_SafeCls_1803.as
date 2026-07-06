package _SafePkg_1804
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1803 implements IMessageComposer
   {
      
      private var _SafeStr_4778:String;
      
      public function _SafeCls_1803(param1:String)
      {
         super();
         _SafeStr_4778 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4778];
      }
      
      public function dispose() : void
      {
         _SafeStr_4778 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1803 = "_-Fo"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
