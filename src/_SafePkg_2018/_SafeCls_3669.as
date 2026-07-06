package _SafePkg_2018
{
   import _SafePkg_2152._SafeCls_3162;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3669 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3669(param1:Function)
      {
         super(param1,_SafeCls_3162);
      }
      
      public function getParser() : _SafeCls_3162
      {
         return _SafeStr_4545 as _SafeCls_3162;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3162 = "_-rA"
 * @identifier _SafeCls_3669 = "_-a2z"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
