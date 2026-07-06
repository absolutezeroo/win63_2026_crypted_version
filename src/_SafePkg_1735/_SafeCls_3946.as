package _SafePkg_1735
{
   import _SafePkg_2524._SafeCls_2523;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3946 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3946(param1:Function)
      {
         super(param1,_SafeCls_2523);
      }
      
      public function getParser() : _SafeCls_2523
      {
         return _SafeStr_4545 as _SafeCls_2523;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2523 = "_-H1i"
 * @identifier _SafeCls_3946 = "_-wz"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
