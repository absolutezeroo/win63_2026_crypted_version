package _SafePkg_1764
{
   import _SafePkg_1755._SafeCls_4176;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2895 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2895(param1:Function)
      {
         super(param1,_SafeCls_4176);
      }
      
      public function get success() : Boolean
      {
         return _SafeCls_4176(_SafeStr_4545).success;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2895 = "_-F2y"
 * @identifier _SafeCls_4176 = "_-qZ"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
