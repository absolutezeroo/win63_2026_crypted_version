package _SafePkg_3435
{
   import _SafePkg_3525._SafeCls_4339;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3434 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3434(param1:Function)
      {
         super(param1,_SafeCls_4339);
      }
      
      public function getParser() : _SafeCls_4339
      {
         return _SafeStr_4545 as _SafeCls_4339;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3434 = "_-V1m"
 * @identifier _SafeCls_4339 = "_-nW"
 * @identifier _SafePkg_3435 = "_-r16"
 * @identifier _SafePkg_3525 = "_-GI"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
