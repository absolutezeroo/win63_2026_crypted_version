package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_2063;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2099 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2099(param1:Function)
      {
         super(param1,_SafeCls_2063);
      }
      
      public function getParser() : _SafeCls_2063
      {
         return this._SafeStr_4545 as _SafeCls_2063;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
