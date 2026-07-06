package _SafePkg_2768
{
   import _SafePkg_2704._SafeCls_3698;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3692 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3692(param1:Function)
      {
         super(param1,_SafeCls_3698);
      }
      
      public function getParser() : _SafeCls_3698
      {
         return _SafeStr_4545 as _SafeCls_3698;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3692 = "_-81"
 * @identifier _SafeCls_3698 = "_-J2L"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafePkg_2768 = "_-D2e"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
