package _SafePkg_2810
{
   import _SafePkg_2470._SafeCls_2774;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3652 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3652(param1:Function)
      {
         super(param1,_SafeCls_2774);
      }
      
      public function getParser() : _SafeCls_2774
      {
         return this._SafeStr_4545 as _SafeCls_2774;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2774 = "_-Q1X"
 * @identifier _SafeCls_3652 = "_-3n"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafePkg_2810 = "_-4K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
