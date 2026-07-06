package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1941 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_1941(param1:int)
      {
         super();
         _SafeStr_4556.push(param1);
      }
      
      public function dispose() : void
      {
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
 * @identifier _SafeCls_1941 = "_-Q2C"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
