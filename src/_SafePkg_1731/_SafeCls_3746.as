package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_4410;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3746 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3746(param1:Function)
      {
         super(param1,_SafeCls_4410);
      }
      
      public function get giverUserId() : int
      {
         return _SafeCls_4410(_SafeStr_4545).giverUserId;
      }
      
      public function get handItemType() : int
      {
         return _SafeCls_4410(_SafeStr_4545).handItemType;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3746 = "_-42o"
 * @identifier _SafeCls_4410 = "_-01D"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
