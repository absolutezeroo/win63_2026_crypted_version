package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2746;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1940 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1940(param1:Function)
      {
         super(param1,_SafeCls_2746);
      }
      
      public function get baseRoomId() : int
      {
         return _SafeCls_2746(_SafeStr_4545).baseRoomId;
      }
      
      public function get groupId() : int
      {
         return _SafeCls_2746(_SafeStr_4545).groupId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1940 = "_-N2K"
 * @identifier _SafeCls_2746 = "_-W1C"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
