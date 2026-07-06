package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_3604;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1851 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1851(param1:Function)
      {
         super(param1,_SafeCls_3604);
      }
      
      public function get userId() : int
      {
         return (_SafeStr_4545 as _SafeCls_3604).userId;
      }
      
      public function get relationshipStatusMap() : _SafeCls_481
      {
         return (_SafeStr_4545 as _SafeCls_3604).relationshipStatusMap;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1851 = "_-dU"
 * @identifier _SafeCls_3604 = "_-X2r"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
