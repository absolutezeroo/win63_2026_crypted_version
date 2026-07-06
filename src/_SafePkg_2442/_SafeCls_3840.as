package _SafePkg_2442
{
   import _SafePkg_2726._SafeCls_3182;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3840 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3840(param1:Function)
      {
         super(param1,_SafeCls_3182);
      }
      
      public function getParser() : _SafeCls_3182
      {
         return _SafeStr_4545 as _SafeCls_3182;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3182 = "_-21J"
 * @identifier _SafeCls_3840 = "_-L1f"
 * @identifier _SafePkg_2442 = "_-LN"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
