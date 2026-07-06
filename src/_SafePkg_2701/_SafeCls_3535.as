package _SafePkg_2701
{
   import _SafePkg_4264._SafeCls_4389;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3535 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3535(param1:Function)
      {
         super(param1,_SafeCls_4389);
      }
      
      public function getParser() : _SafeCls_4389
      {
         return _SafeStr_4545 as _SafeCls_4389;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3535 = "_-pZ"
 * @identifier _SafeCls_4389 = "_-I1j"
 * @identifier _SafePkg_2701 = "_-r1e"
 * @identifier _SafePkg_4264 = "_-32M"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
