package _SafePkg_3987
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3986 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3986(param1:Boolean, param2:int, param3:String, param4:int)
      {
         super();
         _SafeStr_4642 = [];
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         _SafeStr_4642.push(param3 == null ? "" : param3);
         _SafeStr_4642.push(param4);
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
 * @identifier _SafeCls_3986 = "_-61m"
 * @identifier _SafePkg_3987 = "_-o1g"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
