package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4048;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3876 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3876(param1:Function)
      {
         super(param1,_SafeCls_4048);
      }
      
      public function getParser() : _SafeCls_4048
      {
         return _SafeStr_4545 as _SafeCls_4048;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3876 = "_-S21"
 * @identifier _SafeCls_4048 = "_-L1H"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
