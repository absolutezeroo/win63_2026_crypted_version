package _SafePkg_1899
{
   import _SafePkg_1932._SafeCls_1990;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1967 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1967(param1:Function)
      {
         super(param1,_SafeCls_1990);
      }
      
      public function getParser() : _SafeCls_1990
      {
         return _SafeStr_4545 as _SafeCls_1990;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1967 = "_-Ee"
 * @identifier _SafeCls_1990 = "_-9q"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
