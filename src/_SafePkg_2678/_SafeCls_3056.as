package _SafePkg_2678
{
   import _SafePkg_3895._SafeCls_4315;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3056 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3056(param1:Function)
      {
         super(param1,_SafeCls_4315);
      }
      
      public function getParser() : _SafeCls_4315
      {
         return _SafeStr_4545 as _SafeCls_4315;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3056 = "_-I27"
 * @identifier _SafeCls_4315 = "_-d17"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafePkg_3895 = "_-O1d"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
