package _SafePkg_1929
{
   import _SafePkg_1744._SafeCls_3537;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1928 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1928(param1:Function)
      {
         super(param1,_SafeCls_3537);
      }
      
      public function getParser() : _SafeCls_3537
      {
         return _SafeStr_4545 as _SafeCls_3537;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_3537 = "_-4U"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
