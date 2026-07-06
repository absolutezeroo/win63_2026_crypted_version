package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_3292;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2274 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2274(param1:Function)
      {
         super(param1,_SafeCls_3292);
      }
      
      public function getParser() : _SafeCls_3292
      {
         return _SafeStr_4545 as _SafeCls_3292;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2274 = "_-e10"
 * @identifier _SafeCls_3292 = "_-K1t"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
