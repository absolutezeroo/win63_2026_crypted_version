package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2300 implements IMessageParser
   {
      
      private var _SafeStr_5699:int;
      
      private var _nameValidationInfo:String;
      
      public function _SafeCls_2300()
      {
         super();
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function get nameValidationInfo() : String
      {
         return _nameValidationInfo;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5699 = -1;
         _nameValidationInfo = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readInteger();
         _nameValidationInfo = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2300 = "_-Z2U"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5699 = "_-52C"
 */
