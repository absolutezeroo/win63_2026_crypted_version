package _SafePkg_2939
{
   import _SafePkg_1917.DiscordPreferences;
   import _SafePkg_1917._SafeCls_4070;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2938 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2938(param1:Function)
      {
         super(param1,_SafeCls_4070);
      }
      
      public function getParser() : _SafeCls_4070
      {
         return this._SafeStr_4545 as _SafeCls_4070;
      }
      
      public function get preferences() : DiscordPreferences
      {
         return getParser().preferences;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2938 = "_-G1z"
 * @identifier _SafeCls_4070 = "_-T2M"
 * @identifier _SafePkg_1917 = "_-lu"
 * @identifier _SafePkg_2939 = "_-n1q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
