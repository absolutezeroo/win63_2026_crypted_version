package _SafePkg_1910
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2980 implements IMessageComposer
   {
      
      public static const _SafeStr_10504:int = 0;
      
      public static const _SafeStr_10410:int = 1;
      
      public static const _SafeStr_10326:int = 2;
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_2980(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
         _SafeStr_4556.push(param3);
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
 * @identifier _SafeCls_2980 = "_-5L"
 * @identifier _SafePkg_1910 = "_-s1N"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_10326 = "_-62Q"
 * @identifier _SafeStr_10410 = "_-S2y"
 * @identifier _SafeStr_10504 = "_-Os"
 */
