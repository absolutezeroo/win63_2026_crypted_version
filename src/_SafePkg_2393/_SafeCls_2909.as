package _SafePkg_2393
{
   import _SafePkg_2554._SafeCls_3500;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2909 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2909(param1:Function)
      {
         super(param1,_SafeCls_3500);
      }
      
      public function getParser() : _SafeCls_3500
      {
         return _SafeStr_4545 as _SafeCls_3500;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2909 = "_-59"
 * @identifier _SafeCls_3500 = "_-E2B"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
