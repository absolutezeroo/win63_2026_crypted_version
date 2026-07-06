package _SafePkg_2248
{
   import _SafePkg_2265._SafeCls_4160;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3560 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3560(param1:Function)
      {
         super(param1,_SafeCls_4160);
      }
      
      public function getParser() : _SafeCls_4160
      {
         return this._SafeStr_4545 as _SafeCls_4160;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3560 = "_-D1I"
 * @identifier _SafeCls_4160 = "_-122"
 * @identifier _SafePkg_2248 = "_-m1H"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
