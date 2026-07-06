package _SafePkg_2213
{
   import _SafePkg_2918._SafeCls_3507;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3646 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3646(param1:Function)
      {
         super(param1,_SafeCls_3507);
      }
      
      public function getParser() : _SafeCls_3507
      {
         return _SafeStr_4545 as _SafeCls_3507;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3507 = "_-42U"
 * @identifier _SafeCls_3646 = "_-PR"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
