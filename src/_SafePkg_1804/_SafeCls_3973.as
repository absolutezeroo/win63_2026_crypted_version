package _SafePkg_1804
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3973 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3973(param1:String, param2:String, param3:String, param4:int, param5:int, param6:int)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
         this._SafeStr_4642.push(param4);
         this._SafeStr_4642.push(param5);
         this._SafeStr_4642.push(param6);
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
 * @identifier _SafeCls_3973 = "_-v19"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
