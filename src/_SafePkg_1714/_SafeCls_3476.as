package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3476 implements IMessageParser
   {
      
      private var _errorCode:String = "";
      
      public function _SafeCls_3476()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _errorCode = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _errorCode = param1.readString();
         return true;
      }
      
      public function get errorCode() : String
      {
         return _errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3476 = "_-T2d"
 * @identifier _SafePkg_1714 = "_-H1u"
 */
