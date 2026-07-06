package _SafePkg_2459
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2458 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = null;
      
      public function _SafeCls_2458(param1:int)
      {
         super();
         _SafeStr_4556 = [param1];
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2458 = "_-h1x"
 * @identifier _SafePkg_2459 = "_-Lc"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
