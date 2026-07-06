package _SafePkg_2213
{
   import _SafePkg_2918._SafeCls_4260;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3585 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3585(param1:Function)
      {
         super(param1,_SafeCls_4260);
      }
      
      public function get secondsRemaining() : int
      {
         return _SafeCls_4260(_SafeStr_4545).secondsRemaining;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3585 = "_-11Z"
 * @identifier _SafeCls_4260 = "_-P13"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
