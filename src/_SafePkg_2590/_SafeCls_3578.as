package _SafePkg_2590
{
   import _SafePkg_2488._SafeCls_3865;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3578 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3578(param1:Function)
      {
         super(param1,_SafeCls_3865);
      }
      
      public function getParser() : _SafeCls_3865
      {
         return _SafeStr_4545 as _SafeCls_3865;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3578 = "_-p1I"
 * @identifier _SafeCls_3865 = "_-82j"
 * @identifier _SafePkg_2488 = "_-L2y"
 * @identifier _SafePkg_2590 = "_-l1O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
