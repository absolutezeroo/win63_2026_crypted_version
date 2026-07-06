package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_3737;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3036 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3036(param1:Function)
      {
         super(param1,_SafeCls_3737);
      }
      
      public function getParser() : _SafeCls_3737
      {
         return _SafeStr_4545 as _SafeCls_3737;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3036 = "_-w1N"
 * @identifier _SafeCls_3737 = "_-f1c"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
