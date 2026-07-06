package _SafePkg_1899
{
   import _SafePkg_1932._SafeCls_2414;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2045 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2045(param1:Function)
      {
         super(param1,_SafeCls_2414);
      }
      
      public function getParser() : _SafeCls_2414
      {
         return _SafeStr_4545 as _SafeCls_2414;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2045 = "_-AE"
 * @identifier _SafeCls_2414 = "_-N1H"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
