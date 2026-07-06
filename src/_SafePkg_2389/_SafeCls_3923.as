package _SafePkg_2389
{
   import _SafePkg_2899._SafeCls_4041;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3923 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3923(param1:Function)
      {
         super(param1,_SafeCls_4041);
      }
      
      public function getParser() : _SafeCls_4041
      {
         return this._SafeStr_4545 as _SafeCls_4041;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3923 = "_-b1X"
 * @identifier _SafeCls_4041 = "_-41V"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
