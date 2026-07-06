package _SafePkg_2511
{
   import _SafePkg_2401._SafeCls_3342;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2996 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2996(param1:Function)
      {
         super(param1,_SafeCls_3342);
      }
      
      public function getParser() : _SafeCls_3342
      {
         return _SafeStr_4545 as _SafeCls_3342;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2996 = "_-Yz"
 * @identifier _SafeCls_3342 = "_-OH"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafePkg_2511 = "_-31w"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
