package _SafePkg_1735
{
   import _SafePkg_2524._SafeCls_2830;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3060 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3060(param1:Function)
      {
         super(param1,_SafeCls_2830);
      }
      
      public function getParser() : _SafeCls_2830
      {
         return _SafeStr_4545 as _SafeCls_2830;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2830 = "_-4d"
 * @identifier _SafeCls_3060 = "_-X3"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
