package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_4122;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3866 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3866(param1:Function)
      {
         super(param1,_SafeCls_4122);
      }
      
      public function getParser() : _SafeCls_4122
      {
         return _SafeStr_4545 as _SafeCls_4122;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3866 = "_-U2X"
 * @identifier _SafeCls_4122 = "_-i1O"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
