package _SafePkg_2511
{
   import _SafePkg_2401._SafeCls_4437;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2595 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2595(param1:Function)
      {
         super(param1,_SafeCls_4437);
      }
      
      public function getParser() : _SafeCls_4437
      {
         return _SafeStr_4545 as _SafeCls_4437;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2595 = "_-F1V"
 * @identifier _SafeCls_4437 = "_-eH"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafePkg_2511 = "_-31w"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
