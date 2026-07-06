package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_1890;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2306 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2306(param1:Function)
      {
         super(param1,_SafeCls_1890);
      }
      
      public function getParser() : _SafeCls_1890
      {
         return _SafeStr_4545 as _SafeCls_1890;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1890 = "_-D2w"
 * @identifier _SafeCls_2306 = "_-V2V"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
