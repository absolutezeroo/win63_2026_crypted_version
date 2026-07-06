package _SafePkg_1960
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1959 implements IMessageComposer
   {
      
      private var _SafeStr_5626:Array;
      
      public function _SafeCls_1959(param1:int, param2:String = "", param3:int = -1)
      {
         super();
         _SafeStr_5626 = [param1,param2,param3];
      }
      
      public function dispose() : void
      {
         _SafeStr_5626 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_5626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1959 = "_-a2D"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafeStr_5626 = "_-oI"
 */
