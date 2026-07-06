package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2893 implements IMessageParser
   {
      
      private var _errorCode:int;
      
      public function _SafeCls_2893()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _errorCode = param1.readInteger();
         return true;
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2893 = "_-Gb"
 * @identifier _SafePkg_1820 = "_-B1Z"
 */
