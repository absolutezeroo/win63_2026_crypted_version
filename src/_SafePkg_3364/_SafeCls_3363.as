package _SafePkg_3364
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3363 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3363(param1:int)
      {
         super();
         _SafeStr_4642.push(param1);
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
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3363 = "_-J2Q"
 * @identifier _SafePkg_3364 = "_-cm"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
