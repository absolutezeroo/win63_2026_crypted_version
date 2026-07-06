package _SafePkg_2744
{
   import _SafePkg_2623._SafeCls_3538;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3753 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3753(param1:Function)
      {
         super(param1,_SafeCls_3538);
      }
      
      public function getParser() : _SafeCls_3538
      {
         return _SafeStr_4545 as _SafeCls_3538;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3538 = "_-42M"
 * @identifier _SafeCls_3753 = "_-a29"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafePkg_2744 = "_-iv"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
