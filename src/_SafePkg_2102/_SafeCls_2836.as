package _SafePkg_2102
{
   import _SafePkg_2184._SafeCls_4246;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2836 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2836(param1:Function)
      {
         super(param1,_SafeCls_4246);
      }
      
      public function getParser() : _SafeCls_4246
      {
         return _SafeStr_4545 as _SafeCls_4246;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2836 = "_-w19"
 * @identifier _SafeCls_4246 = "_-Z2J"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
