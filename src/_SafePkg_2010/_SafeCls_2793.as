package _SafePkg_2010
{
   import _SafePkg_1810._SafeCls_3586;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2793 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2793(param1:Function)
      {
         super(param1,_SafeCls_3586);
      }
      
      public function getParser() : _SafeCls_3586
      {
         return _SafeStr_4545 as _SafeCls_3586;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2793 = "_-V1q"
 * @identifier _SafeCls_3586 = "_-Q14"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
