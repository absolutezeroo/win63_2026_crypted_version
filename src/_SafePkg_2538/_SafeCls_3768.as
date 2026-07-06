package _SafePkg_2538
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_2783;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3768 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3768(param1:Function)
      {
         super(param1,_SafeCls_2783);
      }
      
      public function getParser() : _SafeCls_2783
      {
         return this._SafeStr_4545 as _SafeCls_2783;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2783 = "_-7d"
 * @identifier _SafeCls_3768 = "_-d1K"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
