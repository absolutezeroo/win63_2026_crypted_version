package _SafePkg_2248
{
   import _SafePkg_2265._SafeCls_4422;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3589 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3589(param1:Function)
      {
         super(param1,_SafeCls_4422);
      }
      
      public function getParser() : _SafeCls_4422
      {
         return this._SafeStr_4545 as _SafeCls_4422;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3589 = "_-12P"
 * @identifier _SafeCls_4422 = "_-W1I"
 * @identifier _SafePkg_2248 = "_-m1H"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
