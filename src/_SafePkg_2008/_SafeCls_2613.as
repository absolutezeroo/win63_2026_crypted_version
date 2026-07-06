package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_4032;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2613 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2613(param1:Function)
      {
         super(param1,_SafeCls_4032);
      }
      
      public function getParser() : _SafeCls_4032
      {
         return this._SafeStr_4545 as _SafeCls_4032;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2613 = "_-qG"
 * @identifier _SafeCls_4032 = "_-h18"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
