package _SafePkg_1719
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2955 implements IMessageParser
   {
      
      private var _errorCode:int = 0;
      
      private var _SafeStr_9498:String;
      
      public function _SafeCls_2955()
      {
         super();
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
      
      public function get filteredText() : String
      {
         return _SafeStr_9498;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _errorCode = param1.readInteger();
         _SafeStr_9498 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2955 = "_-11v"
 * @identifier _SafePkg_1719 = "_-81e"
 * @identifier _SafeStr_9498 = "_-RJ"
 */
