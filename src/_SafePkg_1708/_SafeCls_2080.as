package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_2792;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2080 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2080(param1:Function)
      {
         super(param1,_SafeCls_2792);
      }
      
      public function get noobnessLevel() : int
      {
         return (this._SafeStr_4545 as _SafeCls_2792).noobnessLevel;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2080 = "_-02U"
 * @identifier _SafeCls_2792 = "_-s6"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
