package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_4121;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2419 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2419(param1:Function)
      {
         super(param1,_SafeCls_4121);
      }
      
      public function getParser() : _SafeCls_4121
      {
         return _SafeStr_4545 as _SafeCls_4121;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2419 = "_-71V"
 * @identifier _SafeCls_4121 = "_-S2V"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
