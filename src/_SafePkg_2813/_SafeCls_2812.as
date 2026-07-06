package _SafePkg_2813
{
   import _SafePkg_4181._SafeCls_4180;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2812 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2812(param1:Function)
      {
         super(param1,_SafeCls_4180);
      }
      
      public function getParser() : _SafeCls_4180
      {
         return _SafeStr_4545 as _SafeCls_4180;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2812 = "_-Z2x"
 * @identifier _SafeCls_4180 = "_-V1P"
 * @identifier _SafePkg_2813 = "_-02V"
 * @identifier _SafePkg_4181 = "_-N1K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
