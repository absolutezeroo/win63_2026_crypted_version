package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_2267;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2115 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2115(param1:Function)
      {
         super(param1,_SafeCls_2267);
      }
      
      public function getParser() : _SafeCls_2267
      {
         return this._SafeStr_4545 as _SafeCls_2267;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2115 = "_-5h"
 * @identifier _SafeCls_2267 = "_-j8"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
