package _SafePkg_3022
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3021 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3021(param1:String, param2:String)
      {
         super();
         _SafeStr_4556.push(param2);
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
 * @identifier _SafeCls_3021 = "_-Z28"
 * @identifier _SafePkg_3022 = "_-O2w"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
