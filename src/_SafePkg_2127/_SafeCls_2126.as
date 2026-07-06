package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1841;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2126 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2126(param1:Function)
      {
         super(param1,_SafeCls_1841);
      }
      
      public function getParser() : _SafeCls_1841
      {
         return _SafeStr_4545 as _SafeCls_1841;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1841 = "_-rg"
 * @identifier _SafeCls_2126 = "_-R0"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
