package _SafePkg_2781
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3569 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_3569(param1:String)
      {
         super();
         _SafeStr_4556 = [];
         _SafeStr_4556.push(param1);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3569 = "_-h1P"
 * @identifier _SafePkg_2781 = "_-I13"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
