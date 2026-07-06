package _SafePkg_1899
{
   import _SafePkg_1932._SafeCls_3433;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2225 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2225(param1:Function)
      {
         super(param1,_SafeCls_3433);
      }
      
      public function getParser() : _SafeCls_3433
      {
         return _SafeStr_4545 as _SafeCls_3433;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2225 = "_-C1g"
 * @identifier _SafeCls_3433 = "_-n3"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
