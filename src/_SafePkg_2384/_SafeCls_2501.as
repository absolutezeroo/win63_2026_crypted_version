package _SafePkg_2384
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2501 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2501(param1:int, param2:Boolean, param3:Boolean, param4:Boolean)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2 ? 1 : 0);
         this._SafeStr_4642.push(param3 ? 1 : 0);
         this._SafeStr_4642.push(param4 ? 1 : 0);
      }
      
      public function getMessageArray() : Array
      {
         return this._SafeStr_4642;
      }
      
      public function dispose() : void
      {
         this._SafeStr_4642 = null;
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
 * @identifier _SafeCls_2501 = "_-RZ"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
