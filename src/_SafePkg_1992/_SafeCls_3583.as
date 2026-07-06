package _SafePkg_1992
{
   import _SafePkg_2231._SafeCls_2799;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3583 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3583(param1:Function)
      {
         super(param1,_SafeCls_2799);
      }
      
      public function getParser() : _SafeCls_2799
      {
         return _SafeStr_4545 as _SafeCls_2799;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2799 = "_-y4"
 * @identifier _SafeCls_3583 = "_-Tk"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
