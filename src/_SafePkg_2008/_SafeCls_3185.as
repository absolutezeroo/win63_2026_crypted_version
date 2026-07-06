package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_3636;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3185 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3185(param1:Function)
      {
         super(param1,_SafeCls_3636);
      }
      
      public function getParser() : _SafeCls_3636
      {
         return this._SafeStr_4545 as _SafeCls_3636;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3185 = "_-W1u"
 * @identifier _SafeCls_3636 = "_-F2H"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
