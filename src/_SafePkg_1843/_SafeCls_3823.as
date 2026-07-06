package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_4316;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3823 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3823(param1:Function)
      {
         super(param1,_SafeCls_4316);
      }
      
      public function getParser() : _SafeCls_4316
      {
         return _SafeStr_4545 as _SafeCls_4316;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3823 = "_-a1u"
 * @identifier _SafeCls_4316 = "_-F10"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
