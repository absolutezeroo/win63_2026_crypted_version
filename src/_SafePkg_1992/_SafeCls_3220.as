package _SafePkg_1992
{
   import _SafePkg_2231._SafeCls_3718;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3220 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3220(param1:Function)
      {
         super(param1,_SafeCls_3718);
      }
      
      public function getParser() : _SafeCls_3718
      {
         return _SafeStr_4545 as _SafeCls_3718;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3220 = "_-n1H"
 * @identifier _SafeCls_3718 = "_-4D"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
