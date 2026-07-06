package _SafePkg_2417
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3186 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3186(param1:int, param2:String, param3:String, param4:Boolean, param5:Boolean, param6:int, param7:int, param8:int, param9:Boolean)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         _SafeStr_4642.push(param3);
         _SafeStr_4642.push(param4);
         _SafeStr_4642.push(param5);
         _SafeStr_4642.push(param6);
         _SafeStr_4642.push(param7);
         _SafeStr_4642.push(param8);
         _SafeStr_4642.push(param9);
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
 * @identifier _SafeCls_3186 = "_-Ai"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
