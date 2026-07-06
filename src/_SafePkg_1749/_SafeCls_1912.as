package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1912 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_1912(param1:int, param2:int, param3:String, param4:int)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
         _SafeStr_4556.push(param3);
         _SafeStr_4556.push(param4);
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
 * @identifier _SafeCls_1912 = "_-H0"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
