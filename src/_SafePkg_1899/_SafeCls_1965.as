package _SafePkg_1899
{
   import _SafePkg_1932._SafeCls_3349;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1965 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1965(param1:Function)
      {
         super(param1,_SafeCls_3349);
      }
      
      public function getParser() : _SafeCls_3349
      {
         return _SafeStr_4545 as _SafeCls_3349;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1965 = "_-r1M"
 * @identifier _SafeCls_3349 = "_-N2H"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
