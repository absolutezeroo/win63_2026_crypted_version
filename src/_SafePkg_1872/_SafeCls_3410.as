package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3410 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3410(param1:int, param2:int)
      {
         super();
         _SafeStr_4642 = [param1,param2];
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4642 == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3410 = "_-gD"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
