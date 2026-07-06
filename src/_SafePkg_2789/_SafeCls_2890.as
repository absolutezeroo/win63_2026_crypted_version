package _SafePkg_2789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2890 implements IMessageComposer, _SafeCls_47
   {
      
      public static var _SafeStr_10333:Boolean = true;
      
      public static var _SafeStr_10373:Boolean = false;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2890(param1:int, param2:Boolean, param3:String)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         _SafeStr_4642.push(param3);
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
 * @identifier _SafeCls_2890 = "_-R2t"
 * @identifier _SafePkg_2789 = "_-F1T"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_10333 = "_-wg"
 * @identifier _SafeStr_10373 = "_-m1e"
 */
