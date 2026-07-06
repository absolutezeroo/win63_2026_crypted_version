package _SafePkg_2989
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3638 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3638(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         _SafeStr_4642.push(param3);
         _SafeStr_4642.push(param4);
         _SafeStr_4642.push(param5);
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
 * @identifier _SafeCls_3638 = "_-is"
 * @identifier _SafePkg_2989 = "_-TZ"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
