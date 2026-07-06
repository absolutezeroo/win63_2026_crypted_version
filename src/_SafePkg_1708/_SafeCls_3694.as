package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_4080;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3694 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3694(param1:Function)
      {
         super(param1,_SafeCls_4080);
      }
      
      private function getParser() : _SafeCls_4080
      {
         return this._SafeStr_4545 as _SafeCls_4080;
      }
      
      public function get machineID() : String
      {
         return getParser().machineID;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3694 = "_-X19"
 * @identifier _SafeCls_4080 = "_-60"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
