package _SafePkg_1804
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3653 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3653(param1:int, param2:String, param3:String)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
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
 * @identifier _SafeCls_3653 = "_-A24"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
