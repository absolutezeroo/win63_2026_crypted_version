package _SafePkg_1804
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2544 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2544(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
         this._SafeStr_4642.push(param4);
      }
      
      public function addObj(param1:int, param2:int) : void
      {
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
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
 * @identifier _SafeCls_2544 = "_-H"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
