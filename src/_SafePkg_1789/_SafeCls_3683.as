package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3683 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3683(param1:int)
      {
         super();
         _SafeStr_4556.push(param1);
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
 * @identifier _SafeCls_3683 = "_-R2q"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
