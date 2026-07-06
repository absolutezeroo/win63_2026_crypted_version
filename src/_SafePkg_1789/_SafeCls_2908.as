package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2908 implements IMessageComposer
   {
      
      public static const _SafeStr_10460:int = 0;
      
      public static const _SafeStr_10507:int = 1;
      
      public static const _SafeStr_11699:int = 2;
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_2908(param1:int, param2:int, param3:String, param4:int)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
         _SafeStr_4556.push(param3);
         _SafeStr_4556.push(param4);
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
 * @identifier _SafeCls_2908 = "_-3i"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_10460 = "_-X5"
 * @identifier _SafeStr_10507 = "_-P2n"
 * @identifier _SafeStr_11699 = "_-e1q"
 */
