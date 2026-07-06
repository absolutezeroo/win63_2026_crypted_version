package _SafePkg_1719
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1718 implements IMessageParser
   {
      
      private var _SafeStr_8049:Boolean;
      
      public function _SafeCls_1718()
      {
         super();
      }
      
      public function get canShowInterstitial() : Boolean
      {
         return _SafeStr_8049;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8049 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8049 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1718 = "_-9m"
 * @identifier _SafePkg_1719 = "_-81e"
 * @identifier _SafeStr_8049 = "_-D2V"
 */
