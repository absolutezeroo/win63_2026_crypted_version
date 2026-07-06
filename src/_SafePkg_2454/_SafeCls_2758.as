package _SafePkg_2454
{
   import _SafePkg_3516._SafeCls_4240;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2758 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2758(param1:Function)
      {
         super(param1,_SafeCls_4240);
      }
      
      public function getParser() : _SafeCls_4240
      {
         return _SafeStr_4545 as _SafeCls_4240;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2758 = "_-m1D"
 * @identifier _SafeCls_4240 = "_-c1Y"
 * @identifier _SafePkg_2454 = "_-K2W"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
