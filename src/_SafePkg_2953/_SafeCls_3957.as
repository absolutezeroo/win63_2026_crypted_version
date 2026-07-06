package _SafePkg_2953
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3957 implements IMessageParser
   {
      
      private var _SafeStr_8227:String;
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_3957()
      {
         super();
      }
      
      public function get claimId() : String
      {
         return _SafeStr_8227;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8227 = null;
         _SafeStr_5699 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8227 = param1.readString();
         _SafeStr_5699 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3957 = "_-1L"
 * @identifier _SafePkg_2953 = "_-Yk"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_8227 = "_-B1s"
 */
