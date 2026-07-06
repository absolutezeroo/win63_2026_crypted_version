package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_3332;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2292 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2292(param1:Function)
      {
         super(param1,_SafeCls_3332);
      }
      
      public function getParser() : _SafeCls_3332
      {
         return this._SafeStr_4545 as _SafeCls_3332;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2292 = "_-E23"
 * @identifier _SafeCls_3332 = "_-N1a"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
