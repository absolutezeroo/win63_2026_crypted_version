package _SafePkg_2789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2788 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2788(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_4642 = [param1,param2,param3];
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
 * @identifier _SafeCls_2788 = "_-ED"
 * @identifier _SafePkg_2789 = "_-F1T"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
