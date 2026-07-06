package _SafePkg_3774
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3773 implements IMessageParser
   {
      
      private var _SafeStr_7451:int;
      
      public function _SafeCls_3773()
      {
         super();
      }
      
      public function get requestId() : int
      {
         return _SafeStr_7451;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7451 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7451 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3773 = "_-22g"
 * @identifier _SafePkg_3774 = "_-L1R"
 * @identifier _SafeStr_7451 = "_-uW"
 */
