package _SafePkg_3008
{
   import _SafePkg_4228._SafeCls_4227;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3607 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3607(param1:Function)
      {
         super(param1,_SafeCls_4227);
      }
      
      public function getParser() : _SafeCls_4227
      {
         return this._SafeStr_4545 as _SafeCls_4227;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3607 = "_-T2E"
 * @identifier _SafeCls_4227 = "_-2t"
 * @identifier _SafePkg_3008 = "_-Z1J"
 * @identifier _SafePkg_4228 = "_-4O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
