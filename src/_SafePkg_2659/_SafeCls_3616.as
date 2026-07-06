package _SafePkg_2659
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3616 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3616(param1:String)
      {
         super();
         _SafeStr_4642 = [];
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
 * @identifier _SafeCls_3616 = "_-11q"
 * @identifier _SafePkg_2659 = "_-I6"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
