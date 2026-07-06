package _SafePkg_3838
{
   import _SafePkg_3941._SafeCls_3940;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3837 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3837(param1:Function)
      {
         super(param1,_SafeCls_3940);
      }
      
      public function getParser() : _SafeCls_3940
      {
         return this._SafeStr_4545 as _SafeCls_3940;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3837 = "_-bU"
 * @identifier _SafeCls_3940 = "_-a1N"
 * @identifier _SafePkg_3838 = "_-32A"
 * @identifier _SafePkg_3941 = "_-jn"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
