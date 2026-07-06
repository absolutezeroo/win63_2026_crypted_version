package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4371
   {
      
      private var _SafeStr_9288:String;
      
      public function _SafeCls_4371(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9288 = param1.readString();
      }
      
      public function get perkId() : String
      {
         return _SafeStr_9288;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4371 = "_-i10"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_9288 = "_-J28"
 */
