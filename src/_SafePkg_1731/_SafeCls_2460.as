package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_4030;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2460 extends MessageEvent implements IMessageEvent
   {
      
      public static const _SafeStr_10922:int = 0;
      
      public static const _SafeStr_11031:int = 1;
      
      public function _SafeCls_2460(param1:Function)
      {
         super(param1,_SafeCls_4030);
      }
      
      public function get result() : int
      {
         return (_SafeStr_4545 as _SafeCls_4030).result;
      }
      
      public function get userId() : int
      {
         return (_SafeStr_4545 as _SafeCls_4030).userId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2460 = "_-J1y"
 * @identifier _SafeCls_4030 = "_-D1M"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 * @identifier _SafeStr_10922 = "_-K1w"
 * @identifier _SafeStr_11031 = "_-L1K"
 */
