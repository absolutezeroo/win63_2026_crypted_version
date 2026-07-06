package _SafePkg_2140
{
   import _SafePkg_1927._SafeCls_1926;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2139 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2139(param1:Function)
      {
         super(param1,_SafeCls_1926);
      }
      
      public function getParser() : _SafeCls_1926
      {
         return this._SafeStr_4545 as _SafeCls_1926;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1926 = "_-Wi"
 * @identifier _SafeCls_2139 = "_-L1L"
 * @identifier _SafePkg_1927 = "_-w1C"
 * @identifier _SafePkg_2140 = "_-G1B"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
