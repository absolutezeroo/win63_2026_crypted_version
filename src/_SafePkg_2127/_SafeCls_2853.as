package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4402;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2853 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2853(param1:Function)
      {
         super(param1,_SafeCls_4402);
      }
      
      public function getParser() : _SafeCls_4402
      {
         return _SafeStr_4545 as _SafeCls_4402;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2853 = "_-s1e"
 * @identifier _SafeCls_4402 = "_-92J"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
