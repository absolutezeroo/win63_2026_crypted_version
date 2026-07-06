package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3042 implements IMessageComposer
   {
      
      private var _SafeStr_9084:String;
      
      public function _SafeCls_3042(param1:String)
      {
         super();
         _SafeStr_9084 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9084];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3042 = "_-m12"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_9084 = "_-J1o"
 */
