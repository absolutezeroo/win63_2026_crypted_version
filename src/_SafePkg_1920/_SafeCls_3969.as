package _SafePkg_1920
{
   import _SafePkg_4082._SafeCls_4081;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3969 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3969(param1:Function)
      {
         super(param1,_SafeCls_4081);
      }
      
      public function getParser() : _SafeCls_4081
      {
         return _SafeStr_4545 as _SafeCls_4081;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3969 = "_-Mp"
 * @identifier _SafeCls_4081 = "_-Eo"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
