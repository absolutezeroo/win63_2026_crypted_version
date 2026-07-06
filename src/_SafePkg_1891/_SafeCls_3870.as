package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3870 implements IMessageParser
   {
      
      private var _SafeStr_5371:String;
      
      public function _SafeCls_3870()
      {
         super();
      }
      
      public function get link() : String
      {
         return _SafeStr_5371;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5371 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5371 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3870 = "_-c1M"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5371 = "_-y1z"
 */
