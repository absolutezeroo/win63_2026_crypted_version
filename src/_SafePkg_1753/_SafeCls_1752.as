package _SafePkg_1753
{
   import _SafePkg_2056._SafeCls_3848;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1752 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1752(param1:Function)
      {
         super(param1,_SafeCls_3848);
      }
      
      public function getParser() : _SafeCls_3848
      {
         return _SafeStr_4545 as _SafeCls_3848;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1752 = "_-UP"
 * @identifier _SafeCls_3848 = "_-uc"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
