package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_3028;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2466 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2466(param1:Function)
      {
         super(param1,_SafeCls_3028);
      }
      
      public function getParser() : _SafeCls_3028
      {
         return this._SafeStr_4545 as _SafeCls_3028;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2466 = "_-Q2e"
 * @identifier _SafeCls_3028 = "_-z1d"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
