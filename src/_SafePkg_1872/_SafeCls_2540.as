package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2540 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2540(param1:String, param2:int, param3:int, param4:int, param5:Array, param6:String, param7:String)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
         this._SafeStr_4642.push(param4);
         this._SafeStr_4642.push(param5.length / 2);
         this._SafeStr_4642 = this._SafeStr_4642.concat(param5);
         this._SafeStr_4642.push(param6);
         this._SafeStr_4642.push(param7);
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
 * @identifier _SafeCls_2540 = "_-J1X"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
