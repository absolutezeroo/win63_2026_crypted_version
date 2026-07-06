package _SafePkg_2102
{
   import _SafePkg_2184._SafeCls_2183;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2134 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2134(param1:Function)
      {
         super(param1,_SafeCls_2183);
      }
      
      public function getParser() : _SafeCls_2183
      {
         return _SafeStr_4545 as _SafeCls_2183;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
