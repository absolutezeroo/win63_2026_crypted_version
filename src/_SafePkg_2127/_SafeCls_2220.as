package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2241;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2220 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2220(param1:Function)
      {
         super(param1,_SafeCls_2241);
      }
      
      public function getParser() : _SafeCls_2241
      {
         return _SafeStr_4545 as _SafeCls_2241;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2220 = "_-C2f"
 * @identifier _SafeCls_2241 = "_-2l"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
