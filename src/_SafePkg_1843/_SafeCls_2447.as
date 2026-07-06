package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_3750;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2447 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2447(param1:Function)
      {
         super(param1,_SafeCls_3750);
      }
      
      public function getParser() : _SafeCls_3750
      {
         return _SafeStr_4545 as _SafeCls_3750;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2447 = "_-5Q"
 * @identifier _SafeCls_3750 = "_-XL"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
