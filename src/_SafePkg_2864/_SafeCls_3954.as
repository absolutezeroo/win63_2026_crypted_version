package _SafePkg_2864
{
   import _SafePkg_3095._SafeCls_3675;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3954 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3954(param1:Function)
      {
         super(param1,_SafeCls_3675);
      }
      
      public function getParser() : _SafeCls_3675
      {
         return _SafeStr_4545 as _SafeCls_3675;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3675 = "_-C20"
 * @identifier _SafeCls_3954 = "_-Qh"
 * @identifier _SafePkg_2864 = "_-W2Q"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
