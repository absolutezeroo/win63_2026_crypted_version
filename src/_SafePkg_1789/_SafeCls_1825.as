package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1825 implements IMessageComposer
   {
      
      private var _name:String;
      
      private var _SafeStr_4778:int;
      
      public function _SafeCls_1825(param1:String, param2:int)
      {
         super();
         _name = param1;
         _SafeStr_4778 = param2;
      }
      
      public function getMessageArray() : Array
      {
         return [_name,_SafeStr_4778];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1825 = "_-k1v"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
