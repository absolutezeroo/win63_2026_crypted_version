package _SafePkg_2795
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2794 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2794(param1:String, param2:String)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2794 = "_-S1q"
 * @identifier _SafePkg_2795 = "_-lJ"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
