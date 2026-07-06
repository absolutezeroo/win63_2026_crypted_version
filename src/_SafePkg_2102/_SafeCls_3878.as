package _SafePkg_2102
{
   import _SafePkg_2184._SafeCls_3407;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3878 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3878(param1:Function)
      {
         super(param1,_SafeCls_3407);
      }
      
      public function getParser() : _SafeCls_3407
      {
         return _SafeStr_4545 as _SafeCls_3407;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3407 = "_-G2f"
 * @identifier _SafeCls_3878 = "_-w1E"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
