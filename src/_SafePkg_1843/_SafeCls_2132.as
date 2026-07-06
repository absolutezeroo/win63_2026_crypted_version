package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2138;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2132 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2132(param1:Function)
      {
         super(param1,_SafeCls_2138);
      }
      
      public function getParser() : _SafeCls_2138
      {
         return _SafeStr_4545 as _SafeCls_2138;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2132 = "_-Z2c"
 * @identifier _SafeCls_2138 = "_-A13"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
