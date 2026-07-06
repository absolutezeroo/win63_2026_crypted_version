package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_3906;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2150 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2150(param1:Function)
      {
         super(param1,_SafeCls_3906);
      }
      
      public function get productName() : String
      {
         return (_SafeStr_4545 as _SafeCls_3906).productName;
      }
      
      public function get productDescription() : String
      {
         return (_SafeStr_4545 as _SafeCls_3906).productDescription;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2150 = "_-71e"
 * @identifier _SafeCls_3906 = "_-eb"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
