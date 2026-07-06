package _SafePkg_4018
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4057 implements IMessageParser
   {
      
      private var _SafeStr_5520:String;
      
      public function _SafeCls_4057()
      {
         super();
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5520 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5520 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4057 = "_-RK"
 * @identifier _SafePkg_4018 = "_-Z1r"
 * @identifier _SafeStr_5520 = "_-57"
 */
