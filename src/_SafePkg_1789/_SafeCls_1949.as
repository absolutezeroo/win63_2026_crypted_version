package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1949 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_1949(param1:int, param2:Boolean)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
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
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
