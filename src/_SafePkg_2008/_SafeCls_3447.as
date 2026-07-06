package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_2927;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3447 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3447(param1:Function)
      {
         super(param1,_SafeCls_2927);
      }
      
      public function getParser() : _SafeCls_2927
      {
         return this._SafeStr_4545 as _SafeCls_2927;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2927 = "_-82U"
 * @identifier _SafeCls_3447 = "_-v1v"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
