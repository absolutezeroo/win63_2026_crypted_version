package _SafePkg_2384
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3647 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3647(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         _SafeStr_4642.push(param3);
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
         return _SafeStr_4642 == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3647 = "_-d1P"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
