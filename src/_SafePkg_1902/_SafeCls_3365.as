package _SafePkg_1902
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3365 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3365(param1:Array)
      {
         super();
         _SafeStr_4642.push(param1.length);
         for each(var _loc2_ in param1)
         {
            _SafeStr_4642.push(_loc2_);
         }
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
 * @identifier _SafeCls_3365 = "_-t1H"
 * @identifier _SafePkg_1902 = "_-B1B"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
