package _SafePkg_2018
{
   import _SafePkg_2152._SafeCls_2990;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2947 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2947(param1:Function)
      {
         super(param1,_SafeCls_2990);
      }
      
      public function getParser() : _SafeCls_2990
      {
         return _SafeStr_4545 as _SafeCls_2990;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2947 = "_-i1N"
 * @identifier _SafeCls_2990 = "_-B1R"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
