package _SafePkg_1746
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1881 implements IMessageComposer, _SafeCls_47
   {
      
      private static const _SafeStr_10622:int = 1;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_1881(param1:int = 1)
      {
         super();
         _SafeStr_4642.push(param1);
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
 * @identifier _SafeCls_1881 = "_-j1Z"
 * @identifier _SafePkg_1746 = "_-DX"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_10622 = "_-we"
 */
