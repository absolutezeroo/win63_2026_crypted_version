package _SafePkg_2010
{
   import _SafePkg_1810._SafeCls_3711;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2555 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2555(param1:Function)
      {
         super(param1,_SafeCls_3711);
      }
      
      public function getParser() : _SafeCls_3711
      {
         return _SafeStr_4545 as _SafeCls_3711;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2555 = "_-x1b"
 * @identifier _SafeCls_3711 = "_-BM"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
