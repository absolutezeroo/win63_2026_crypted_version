package _SafePkg_2810
{
   import _SafePkg_2470._SafeCls_4031;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3665 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3665(param1:Function)
      {
         super(param1,_SafeCls_4031);
      }
      
      public function getParser() : _SafeCls_4031
      {
         return this._SafeStr_4545 as _SafeCls_4031;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3665 = "_-41Q"
 * @identifier _SafeCls_4031 = "_-22v"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafePkg_2810 = "_-4K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
