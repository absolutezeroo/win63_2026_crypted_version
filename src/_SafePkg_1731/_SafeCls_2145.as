package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2467;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2145 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2145(param1:Function)
      {
         super(param1,_SafeCls_2467);
      }
      
      public function userId() : int
      {
         return _SafeCls_2467(_SafeStr_4545).userId;
      }
      
      public function furniCount() : int
      {
         return _SafeCls_2467(_SafeStr_4545).furniCount;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2145 = "_-Q1T"
 * @identifier _SafeCls_2467 = "_-g1L"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
