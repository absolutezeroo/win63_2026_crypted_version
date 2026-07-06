package _SafePkg_2454
{
   import _SafePkg_3516._SafeCls_4350;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2453 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2453(param1:Function)
      {
         super(param1,_SafeCls_4350);
      }
      
      public function getParser() : _SafeCls_4350
      {
         return _SafeStr_4545 as _SafeCls_4350;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2453 = "_-AD"
 * @identifier _SafeCls_4350 = "_-G1X"
 * @identifier _SafePkg_2454 = "_-K2W"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
