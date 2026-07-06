package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2728;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3354 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3354(param1:Function)
      {
         super(param1,_SafeCls_2728);
      }
      
      public function getParser() : _SafeCls_2728
      {
         return _SafeStr_4545 as _SafeCls_2728;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2728 = "_-W2o"
 * @identifier _SafeCls_3354 = "_-FM"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
