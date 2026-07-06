package _SafePkg_2810
{
   import _SafePkg_2470._SafeCls_3180;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3133 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3133(param1:Function)
      {
         super(param1,_SafeCls_3180);
      }
      
      public function getParser() : _SafeCls_3180
      {
         return this._SafeStr_4545 as _SafeCls_3180;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3133 = "_-IR"
 * @identifier _SafeCls_3180 = "_-I2l"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafePkg_2810 = "_-4K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
