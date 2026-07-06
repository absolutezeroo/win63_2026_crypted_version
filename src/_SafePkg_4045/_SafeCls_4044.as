package _SafePkg_4045
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4044 implements IMessageParser
   {
      
      private var _SafeStr_8907:Boolean;
      
      public function _SafeCls_4044()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8907 = param1.readBoolean();
         return true;
      }
      
      public function get acknowledged() : Boolean
      {
         return _SafeStr_8907;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4044 = "_-X2b"
 * @identifier _SafePkg_4045 = "_-h7"
 * @identifier _SafeStr_8907 = "_-K2H"
 */
