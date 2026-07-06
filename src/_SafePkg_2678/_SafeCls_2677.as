package _SafePkg_2678
{
   import _SafePkg_3895._SafeCls_3894;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2677 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2677(param1:Function)
      {
         super(param1,_SafeCls_3894);
      }
      
      public function getParser() : _SafeCls_3894
      {
         return _SafeStr_4545 as _SafeCls_3894;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2677 = "_-GB"
 * @identifier _SafeCls_3894 = "_-rr"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafePkg_3895 = "_-O1d"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
