package _SafePkg_2437
{
   import _SafePkg_2942._SafeCls_4359;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2773 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2773(param1:Function)
      {
         super(param1,_SafeCls_4359);
      }
      
      public function getParser() : _SafeCls_4359
      {
         return _SafeStr_4545 as _SafeCls_4359;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2773 = "_-Dd"
 * @identifier _SafeCls_4359 = "_-51H"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
