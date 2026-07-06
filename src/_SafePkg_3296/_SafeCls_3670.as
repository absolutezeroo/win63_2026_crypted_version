package _SafePkg_3296
{
   import _SafePkg_4141._SafeCls_4155;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3670 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3670(param1:Function)
      {
         super(param1,_SafeCls_4155);
      }
      
      public function getParser() : _SafeCls_4155
      {
         return _SafeStr_4545 as _SafeCls_4155;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3670 = "_-w1m"
 * @identifier _SafeCls_4155 = "_-41L"
 * @identifier _SafePkg_3296 = "_-Y1S"
 * @identifier _SafePkg_4141 = "_-h1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
