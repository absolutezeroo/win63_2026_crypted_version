package _SafePkg_1869
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3038 implements IMessageParser
   {
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      public function _SafeCls_3038()
      {
         super();
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5551 = "";
         _SafeStr_4645 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5551 = param1.readString();
         _SafeStr_4645 = param1.readString();
         if(_SafeStr_4645)
         {
            _SafeStr_4645 = _SafeStr_4645.toUpperCase();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3038 = "_-D13"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5551 = "_-F2b"
 */
