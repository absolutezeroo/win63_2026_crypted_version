package _SafePkg_2493
{
   import _SafePkg_4074._SafeCls_4203;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2757 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2757(param1:Function)
      {
         super(param1,_SafeCls_4203);
      }
      
      public function getParser() : _SafeCls_4203
      {
         return this._SafeStr_4545 as _SafeCls_4203;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2757 = "_-Df"
 * @identifier _SafeCls_4203 = "_-H11"
 * @identifier _SafePkg_2493 = "_-H2B"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
