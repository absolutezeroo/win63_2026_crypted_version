package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_4151;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3069 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3069(param1:Function)
      {
         super(param1,_SafeCls_4151);
      }
      
      public function getParser() : _SafeCls_4151
      {
         return this._SafeStr_4545 as _SafeCls_4151;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3069 = "_-I1N"
 * @identifier _SafeCls_4151 = "_-z1r"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
