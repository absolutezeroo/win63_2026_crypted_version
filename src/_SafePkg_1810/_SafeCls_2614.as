package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2614 implements IMessageParser
   {
      
      private var _SafeStr_5572:String = "";
      
      public function _SafeCls_2614()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5572 = param1.readString();
         return true;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_5572;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2614 = "_-F2o"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_5572 = "_-X2t"
 */
