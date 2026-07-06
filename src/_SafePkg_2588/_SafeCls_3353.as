package _SafePkg_2588
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3353 implements IMessageParser
   {
      
      private var _SafeStr_7829:int;
      
      public function _SafeCls_3353()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7829 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7829 = param1.readInteger();
         return true;
      }
      
      public function get contractId() : int
      {
         return _SafeStr_7829;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3353 = "_-L1E"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_7829 = "_-3Z"
 */
