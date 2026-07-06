package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2003 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_2003(param1:String)
      {
         super();
         _SafeStr_4556 = [param1];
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
 * @identifier _SafeCls_2003 = "_-db"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
