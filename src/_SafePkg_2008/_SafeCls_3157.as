package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_3897;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3157 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3157(param1:Function)
      {
         super(param1,_SafeCls_3897);
      }
      
      public function getParser() : _SafeCls_3897
      {
         return this._SafeStr_4545 as _SafeCls_3897;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3157 = "_-419"
 * @identifier _SafeCls_3897 = "_-Q1N"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
