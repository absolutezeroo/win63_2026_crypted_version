package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2668;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3819 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3819(param1:Function)
      {
         super(param1,_SafeCls_2668);
      }
      
      public function getParser() : _SafeCls_2668
      {
         return _SafeStr_4545 as _SafeCls_2668;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2668 = "_-8Z"
 * @identifier _SafeCls_3819 = "_-EI"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
