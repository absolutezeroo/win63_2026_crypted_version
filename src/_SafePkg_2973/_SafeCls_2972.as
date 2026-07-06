package _SafePkg_2973
{
   import _SafePkg_2953._SafeCls_2952;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2972 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2972(param1:Function)
      {
         super(param1,_SafeCls_2952);
      }
      
      public function getParser() : _SafeCls_2952
      {
         return _SafeStr_4545 as _SafeCls_2952;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2952 = "_-R1J"
 * @identifier _SafeCls_2972 = "_-i1s"
 * @identifier _SafePkg_2953 = "_-Yk"
 * @identifier _SafePkg_2973 = "_-C26"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
