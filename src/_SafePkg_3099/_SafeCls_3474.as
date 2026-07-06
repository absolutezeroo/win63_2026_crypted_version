package _SafePkg_3099
{
   import _SafePkg_2656._SafeCls_3563;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3474 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3474(param1:Function)
      {
         super(param1,_SafeCls_3563);
      }
      
      public function getParser() : _SafeCls_3563
      {
         return _SafeStr_4545 as _SafeCls_3563;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3474 = "_-911"
 * @identifier _SafeCls_3563 = "_-U1G"
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafePkg_3099 = "_-iq"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
