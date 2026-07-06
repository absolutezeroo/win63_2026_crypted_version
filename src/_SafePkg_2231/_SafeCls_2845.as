package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2845 implements IMessageParser
   {
      
      private var _SafeStr_5626:String;
      
      public function _SafeCls_2845()
      {
         super();
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5626 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5626 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2845 = "_-41S"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_5626 = "_-oI"
 */
