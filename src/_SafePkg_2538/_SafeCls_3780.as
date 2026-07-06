package _SafePkg_2538
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_2964;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3780 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3780(param1:Function)
      {
         super(param1,_SafeCls_2964);
      }
      
      public function getParser() : _SafeCls_2964
      {
         return this._SafeStr_4545 as _SafeCls_2964;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2964 = "_-f1a"
 * @identifier _SafeCls_3780 = "_-Y1V"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
