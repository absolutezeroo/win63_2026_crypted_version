package _SafePkg_1920
{
   import _SafePkg_4082._SafeCls_4256;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3640 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3640(param1:Function)
      {
         super(param1,_SafeCls_4256);
      }
      
      public function getParser() : _SafeCls_4256
      {
         return _SafeStr_4545 as _SafeCls_4256;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3640 = "_-G1Q"
 * @identifier _SafeCls_4256 = "_-v1I"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
