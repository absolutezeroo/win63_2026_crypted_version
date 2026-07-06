package _SafePkg_3111
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade._SafeCls_3049;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3977 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3977(param1:Function)
      {
         super(param1,_SafeCls_3049);
      }
      
      public function getParser() : _SafeCls_3049
      {
         return this._SafeStr_4545 as _SafeCls_3049;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3049 = "_-X10"
 * @identifier _SafeCls_3977 = "_-y1J"
 * @identifier _SafePkg_3111 = "_-QG"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
