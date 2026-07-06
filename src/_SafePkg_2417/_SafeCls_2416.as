package _SafePkg_2417
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2416 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2416(param1:int, param2:ChestItemType, param3:int)
      {
         super();
         _SafeStr_4642.push(param1);
         param2.addToComposer(_SafeStr_4642);
         _SafeStr_4642.push(param3);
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
 * @identifier _SafeCls_2416 = "_-jF"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
