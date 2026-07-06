package _SafePkg_3664
{
   import _SafePkg_3468._SafeCls_4117;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3839 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3839(param1:Function)
      {
         super(param1,_SafeCls_4117);
      }
      
      public function getParser() : _SafeCls_4117
      {
         return _SafeStr_4545 as _SafeCls_4117;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3839 = "_-e3"
 * @identifier _SafeCls_4117 = "_-E3"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafePkg_3664 = "_-Or"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
