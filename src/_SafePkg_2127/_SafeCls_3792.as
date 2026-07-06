package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2605;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3792 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3792(param1:Function)
      {
         super(param1,_SafeCls_2605);
      }
      
      public function getParser() : _SafeCls_2605
      {
         return _SafeStr_4545 as _SafeCls_2605;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2605 = "_-12U"
 * @identifier _SafeCls_3792 = "_-oa"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
