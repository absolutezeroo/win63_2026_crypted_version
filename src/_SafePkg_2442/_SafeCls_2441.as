package _SafePkg_2442
{
   import _SafePkg_2726._SafeCls_2725;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2441 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2441(param1:Function)
      {
         super(param1,_SafeCls_2725);
      }
      
      public function getParser() : _SafeCls_2725
      {
         return _SafeStr_4545 as _SafeCls_2725;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2441 = "_-CI"
 * @identifier _SafeCls_2725 = "_-1w"
 * @identifier _SafePkg_2442 = "_-LN"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
