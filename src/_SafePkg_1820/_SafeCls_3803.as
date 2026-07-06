package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3803 implements IMessageParser
   {
      
      private var _SafeStr_10214:Boolean;
      
      public function _SafeCls_3803()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10214 = param1.readBoolean();
         return true;
      }
      
      public function get isFirstLoginOfDay() : Boolean
      {
         return _SafeStr_10214;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3803 = "_-mm"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_10214 = "_-52c"
 */
