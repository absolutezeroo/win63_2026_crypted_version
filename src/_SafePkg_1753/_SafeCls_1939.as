package _SafePkg_1753
{
   import _SafePkg_2056._SafeCls_2055;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1939 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1939(param1:Function)
      {
         super(param1,_SafeCls_2055);
      }
      
      public function getParser() : _SafeCls_2055
      {
         return _SafeStr_4545 as _SafeCls_2055;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1939 = "_-s1h"
 * @identifier _SafeCls_2055 = "_-Fm"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
