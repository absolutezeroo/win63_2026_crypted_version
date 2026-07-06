package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_4132;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2956 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2956(param1:Function)
      {
         super(param1,_SafeCls_4132);
      }
      
      public function getParser() : _SafeCls_4132
      {
         return _SafeStr_4545 as _SafeCls_4132;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2956 = "_-f1D"
 * @identifier _SafeCls_4132 = "_-G12"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
