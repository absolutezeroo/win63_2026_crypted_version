package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4342;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3925 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3925(param1:Function)
      {
         super(param1,_SafeCls_4342);
      }
      
      public function getParser() : _SafeCls_4342
      {
         return _SafeStr_4545 as _SafeCls_4342;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3925 = "_-PX"
 * @identifier _SafeCls_4342 = "_-R2D"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
