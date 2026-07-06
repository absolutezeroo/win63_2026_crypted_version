package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_3476;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2155 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2155(param1:Function)
      {
         super(param1,_SafeCls_3476);
      }
      
      public function get errorCode() : String
      {
         return (_SafeStr_4545 as _SafeCls_3476).errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2155 = "_-F1R"
 * @identifier _SafeCls_3476 = "_-T2d"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
