package _SafePkg_2393
{
   import _SafePkg_2554._SafeCls_2868;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3510 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3510(param1:Function)
      {
         super(param1,_SafeCls_2868);
      }
      
      public function getParser() : _SafeCls_2868
      {
         return _SafeStr_4545 as _SafeCls_2868;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2868 = "_-Z1"
 * @identifier _SafeCls_3510 = "_-B1a"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
