package _SafePkg_1753
{
   import _SafePkg_2056._SafeCls_2564;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1807 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1807(param1:Function)
      {
         super(param1,_SafeCls_2564);
      }
      
      public function getParser() : _SafeCls_2564
      {
         return _SafeStr_4545 as _SafeCls_2564;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1807 = "_-XE"
 * @identifier _SafeCls_2564 = "_-BO"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
