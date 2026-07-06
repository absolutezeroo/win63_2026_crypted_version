package _SafePkg_2493
{
   import _SafePkg_4074._SafeCls_4091;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3146 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3146(param1:Function)
      {
         super(param1,_SafeCls_4091);
      }
      
      public function getParser() : _SafeCls_4091
      {
         return this._SafeStr_4545 as _SafeCls_4091;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3146 = "_-D21"
 * @identifier _SafeCls_4091 = "_-v1c"
 * @identifier _SafePkg_2493 = "_-H2B"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
