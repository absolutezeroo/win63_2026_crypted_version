package _SafePkg_2538
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_4377;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2965 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2965(param1:Function)
      {
         super(param1,_SafeCls_4377);
      }
      
      public function getParser() : _SafeCls_4377
      {
         return this._SafeStr_4545 as _SafeCls_4377;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2965 = "_-01c"
 * @identifier _SafeCls_4377 = "_-PG"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
