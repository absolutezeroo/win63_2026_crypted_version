package _SafePkg_2478
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_4239;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3379 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3379(param1:Function)
      {
         super(param1,_SafeCls_4239);
      }
      
      public function getParser() : _SafeCls_4239
      {
         return this._SafeStr_4545 as _SafeCls_4239;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3379 = "_-dY"
 * @identifier _SafeCls_4239 = "_-js"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
