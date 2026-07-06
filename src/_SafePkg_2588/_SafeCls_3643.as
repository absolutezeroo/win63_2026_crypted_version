package _SafePkg_2588
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3643 implements IMessageParser
   {
      
      private var _SafeStr_7829:int;
      
      private var _SafeStr_7692:Boolean;
      
      private var _SafeStr_7686:String;
      
      public function _SafeCls_3643()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7829 = 0;
         _SafeStr_7692 = false;
         _SafeStr_7686 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7829 = param1.readInteger();
         _SafeStr_7692 = param1.readBoolean();
         _SafeStr_7686 = param1.readString();
         return true;
      }
      
      public function get contractId() : int
      {
         return _SafeStr_7829;
      }
      
      public function get isSuccess() : Boolean
      {
         return _SafeStr_7692;
      }
      
      public function get failCode() : String
      {
         return _SafeStr_7686;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3643 = "_-kr"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_7686 = "_-91m"
 * @identifier _SafeStr_7692 = "_-c1Q"
 * @identifier _SafeStr_7829 = "_-3Z"
 */
