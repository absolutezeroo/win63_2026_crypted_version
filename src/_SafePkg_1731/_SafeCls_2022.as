package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_3870;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2022 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2022(param1:Function)
      {
         super(param1,_SafeCls_3870);
      }
      
      public function get link() : String
      {
         return (_SafeStr_4545 as _SafeCls_3870).link;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2022 = "_-X2k"
 * @identifier _SafeCls_3870 = "_-c1M"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
