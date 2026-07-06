package _SafePkg_2393
{
   import _SafePkg_2554._SafeCls_4023;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3668 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3668(param1:Function)
      {
         super(param1,_SafeCls_4023);
      }
      
      public function getParser() : _SafeCls_4023
      {
         return _SafeStr_4545 as _SafeCls_4023;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3668 = "_-xi"
 * @identifier _SafeCls_4023 = "_-E2"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
