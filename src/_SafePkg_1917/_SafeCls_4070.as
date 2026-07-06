package _SafePkg_1917
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4070 implements IMessageParser
   {
      
      private var _preferences:DiscordPreferences;
      
      public function _SafeCls_4070()
      {
         super();
      }
      
      public function get preferences() : DiscordPreferences
      {
         return _preferences;
      }
      
      public function flush() : Boolean
      {
         _preferences = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _preferences = DiscordPreferences.readFromData(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4070 = "_-T2M"
 * @identifier _SafePkg_1917 = "_-lu"
 */
