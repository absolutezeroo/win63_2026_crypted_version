package _SafePkg_2222
{
   import _SafePkg_1737._SafeCls_1736;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2221 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2221(param1:Function)
      {
         super(param1,_SafeCls_1736);
      }
      
      public function getParser() : _SafeCls_1736
      {
         return _SafeStr_4545 as _SafeCls_1736;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1736 = "_-P2d"
 * @identifier _SafeCls_2221 = "_-G2i"
 * @identifier _SafePkg_1737 = "_-82O"
 * @identifier _SafePkg_2222 = "_-21q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
