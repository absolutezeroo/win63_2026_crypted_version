package _SafePkg_3941
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3940 implements IMessageParser
   {
      
      private var _errorCode:int;
      
      private var _SafeStr_7944:int;
      
      private var _SafeStr_7929:String;
      
      public function _SafeCls_3940()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7944 = param1.readInteger();
         _errorCode = param1.readInteger();
         _SafeStr_7929 = param1.readString();
         return true;
      }
      
      public function flush() : Boolean
      {
         _errorCode = 0;
         _SafeStr_7944 = 0;
         _SafeStr_7929 = null;
         return true;
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
      
      public function get messageId() : int
      {
         return _SafeStr_7944;
      }
      
      public function get timestamp() : String
      {
         return _SafeStr_7929;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3940 = "_-a1N"
 * @identifier _SafePkg_3941 = "_-jn"
 * @identifier _SafeStr_7929 = "_-U2S"
 * @identifier _SafeStr_7944 = "_-L2E"
 */
