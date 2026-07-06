package _SafePkg_2478
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_4358;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3245 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3245(param1:Function)
      {
         super(param1,_SafeCls_4358);
      }
      
      public function getParser() : _SafeCls_4358
      {
         return this._SafeStr_4545 as _SafeCls_4358;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3245 = "_-o2"
 * @identifier _SafeCls_4358 = "_-C1A"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
