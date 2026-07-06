package _SafePkg_2010
{
   import _SafePkg_1810._SafeCls_4202;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3209 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3209(param1:Function)
      {
         super(param1,_SafeCls_4202);
      }
      
      public function get enabled() : Boolean
      {
         return (_SafeStr_4545 as _SafeCls_4202).enabled;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3209 = "_-p1f"
 * @identifier _SafeCls_4202 = "_-M2m"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
