package _SafePkg_1741
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2756 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2756(param1:String)
      {
         super();
         _SafeStr_4642.push(param1);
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
 * @identifier _SafeCls_2756 = "_-m1N"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
