package _SafePkg_1992
{
   import _SafePkg_2231._SafeCls_2771;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2629 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2629(param1:Function)
      {
         super(param1,_SafeCls_2771);
      }
      
      public function getParser() : _SafeCls_2771
      {
         return _SafeStr_4545 as _SafeCls_2771;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2629 = "_-U1r"
 * @identifier _SafeCls_2771 = "_-g1W"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
