package _SafePkg_2634
{
   import _SafePkg_2740._SafeCls_4217;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2633 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2633(param1:Function)
      {
         super(param1,_SafeCls_4217);
      }
      
      public function getParser() : _SafeCls_4217
      {
         return _SafeStr_4545 as _SafeCls_4217;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2633 = "_-L2"
 * @identifier _SafeCls_4217 = "_-n1r"
 * @identifier _SafePkg_2634 = "_-AU"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
