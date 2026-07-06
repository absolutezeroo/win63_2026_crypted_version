package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3526;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3591 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3591(param1:Function)
      {
         super(param1,_SafeCls_3526);
      }
      
      public function getParser() : _SafeCls_3526
      {
         return _SafeStr_4545 as _SafeCls_3526;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3526 = "_-C2o"
 * @identifier _SafeCls_3591 = "_-Z1g"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
