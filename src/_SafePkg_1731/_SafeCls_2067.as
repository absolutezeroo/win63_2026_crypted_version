package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2978;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2067 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2067(param1:Function)
      {
         super(param1,_SafeCls_2978);
      }
      
      public function get selectedBadges() : Array
      {
         return (_SafeStr_4545 as _SafeCls_2978).selectedBadges;
      }
      
      public function get userId() : int
      {
         return (_SafeStr_4545 as _SafeCls_2978).userId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2067 = "_-v1C"
 * @identifier _SafeCls_2978 = "_-N2D"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
