package _SafePkg_2744
{
   import _SafePkg_2623._SafeCls_2622;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2743 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2743(param1:Function)
      {
         super(param1,_SafeCls_2622);
      }
      
      public function getParser() : _SafeCls_2622
      {
         return _SafeStr_4545 as _SafeCls_2622;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2622 = "_-le"
 * @identifier _SafeCls_2743 = "_-u1P"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafePkg_2744 = "_-iv"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
