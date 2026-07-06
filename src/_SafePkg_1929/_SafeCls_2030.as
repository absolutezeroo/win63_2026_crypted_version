package _SafePkg_1929
{
   import _SafePkg_1744._SafeCls_1743;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2030 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2030(param1:Function)
      {
         super(param1,_SafeCls_1743);
      }
      
      public function getParser() : _SafeCls_1743
      {
         return _SafeStr_4545 as _SafeCls_1743;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1743 = "_-ra"
 * @identifier _SafeCls_2030 = "_-rZ"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
