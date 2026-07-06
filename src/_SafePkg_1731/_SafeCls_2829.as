package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_4435;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2829 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2829(param1:Function)
      {
         super(param1,_SafeCls_4435);
      }
      
      public function get ignoredUserIds() : Array
      {
         return (_SafeStr_4545 as _SafeCls_4435).ignoredUsers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2829 = "_-b1c"
 * @identifier _SafeCls_4435 = "_-4H"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
