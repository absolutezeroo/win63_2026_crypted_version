package _SafePkg_1992
{
   import _SafePkg_2231._SafeCls_3715;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2907 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2907(param1:Function)
      {
         super(param1,_SafeCls_3715);
      }
      
      public function getParser() : _SafeCls_3715
      {
         return _SafeStr_4545 as _SafeCls_3715;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2907 = "_-I1F"
 * @identifier _SafeCls_3715 = "_-J2j"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
