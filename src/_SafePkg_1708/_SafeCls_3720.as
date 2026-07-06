package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_4178;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3720 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3720(param1:Function)
      {
         super(param1,_SafeCls_4178);
      }
      
      public function getParser() : _SafeCls_4178
      {
         return this._SafeStr_4545 as _SafeCls_4178;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3720 = "_-E27"
 * @identifier _SafeCls_4178 = "_-Y2B"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
