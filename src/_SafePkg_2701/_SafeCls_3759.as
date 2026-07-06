package _SafePkg_2701
{
   import _SafePkg_4264._SafeCls_4277;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3759 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3759(param1:Function)
      {
         super(param1,_SafeCls_4277);
      }
      
      public function getParser() : _SafeCls_4277
      {
         return _SafeStr_4545 as _SafeCls_4277;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3759 = "_-J23"
 * @identifier _SafeCls_4277 = "_-d1r"
 * @identifier _SafePkg_2701 = "_-r1e"
 * @identifier _SafePkg_4264 = "_-32M"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
