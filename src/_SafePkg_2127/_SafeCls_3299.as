package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_3421;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3299 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3299(param1:Function)
      {
         super(param1,_SafeCls_3421);
      }
      
      public function getParser() : _SafeCls_3421
      {
         return _SafeStr_4545 as _SafeCls_3421;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3299 = "_-M1T"
 * @identifier _SafeCls_3421 = "_-Vs"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
