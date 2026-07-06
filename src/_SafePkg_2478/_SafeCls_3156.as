package _SafePkg_2478
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_2476;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3156 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3156(param1:Function)
      {
         super(param1,_SafeCls_2476);
      }
      
      public function getParser() : _SafeCls_2476
      {
         return this._SafeStr_4545 as _SafeCls_2476;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2476 = "_-i1V"
 * @identifier _SafeCls_3156 = "_-nY"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
