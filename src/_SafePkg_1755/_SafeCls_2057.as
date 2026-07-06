package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2057 implements IMessageParser
   {
      
      private var _SafeStr_10254:int;
      
      private var _errorCode:int;
      
      public function _SafeCls_2057()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10254 = param1.readInteger();
         this._errorCode = param1.readInteger();
         return true;
      }
      
      public function get clientMessageId() : int
      {
         return this._SafeStr_10254;
      }
      
      public function get errorCode() : int
      {
         return this._errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2057 = "_-Q1x"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_10254 = "_-T1d"
 */
