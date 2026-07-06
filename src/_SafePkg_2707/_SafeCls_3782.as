package _SafePkg_2707
{
   import _SafePkg_3317._SafeCls_3316;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3782 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3782(param1:Function)
      {
         super(param1,_SafeCls_3316);
      }
      
      public function getParser() : _SafeCls_3316
      {
         return _SafeStr_4545 as _SafeCls_3316;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3316 = "_-od"
 * @identifier _SafeCls_3782 = "_-21Y"
 * @identifier _SafePkg_2707 = "_-wv"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
