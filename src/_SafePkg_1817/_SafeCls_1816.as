package _SafePkg_1817
{
   import _SafePkg_2329._SafeCls_2328;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1816 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1816(param1:Function)
      {
         super(param1,_SafeCls_2328);
      }
      
      public function getParser() : _SafeCls_2328
      {
         return this._SafeStr_4545 as _SafeCls_2328;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1816 = "_-v1Z"
 * @identifier _SafeCls_2328 = "_-rb"
 * @identifier _SafePkg_1817 = "_-NQ"
 * @identifier _SafePkg_2329 = "_-pY"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
