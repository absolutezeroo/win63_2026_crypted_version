package _SafePkg_1778
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2312 implements IMessageComposer
   {
      
      private var _SafeStr_4748:Array;
      
      public function _SafeCls_2312(param1:Array)
      {
         super();
         _SafeStr_4748 = [];
         _SafeStr_4748.push(param1.length);
         _SafeStr_4748 = _SafeStr_4748.concat(param1);
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4748;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2312 = "_-N1X"
 * @identifier _SafePkg_1778 = "_-E1n"
 * @identifier _SafeStr_4748 = "_-B1C"
 */
