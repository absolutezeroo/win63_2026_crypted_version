package _SafePkg_1920
{
   import _SafePkg_4082._SafeCls_4183;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3936 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3936(param1:Function)
      {
         super(param1,_SafeCls_4183);
      }
      
      public function getParser() : _SafeCls_4183
      {
         return _SafeStr_4545 as _SafeCls_4183;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3936 = "_-T1f"
 * @identifier _SafeCls_4183 = "_-b1g"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
