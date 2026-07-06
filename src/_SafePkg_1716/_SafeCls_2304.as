package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_1880;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2304 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2304(param1:Function)
      {
         super(param1,_SafeCls_1880);
      }
      
      public function getParser() : _SafeCls_1880
      {
         return this._SafeStr_4545 as _SafeCls_1880;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1880 = "_-x1n"
 * @identifier _SafeCls_2304 = "_-418"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
