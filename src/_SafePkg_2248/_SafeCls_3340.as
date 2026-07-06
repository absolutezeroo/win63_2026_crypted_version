package _SafePkg_2248
{
   import _SafePkg_2265._SafeCls_4428;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3340 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3340(param1:Function)
      {
         super(param1,_SafeCls_4428);
      }
      
      public function getParser() : _SafeCls_4428
      {
         return this._SafeStr_4545 as _SafeCls_4428;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3340 = "_-b10"
 * @identifier _SafeCls_4428 = "_-U1v"
 * @identifier _SafePkg_2248 = "_-m1H"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
