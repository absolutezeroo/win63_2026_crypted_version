package _SafePkg_1759
{
   import _SafePkg_1869._SafeCls_3038;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1758 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1758(param1:Function)
      {
         super(param1,_SafeCls_3038);
      }
      
      private function getParser() : _SafeCls_3038
      {
         return this._SafeStr_4545 as _SafeCls_3038;
      }
      
      public function get figure() : String
      {
         return (_SafeStr_4545 as _SafeCls_3038).figure;
      }
      
      public function get gender() : String
      {
         return (_SafeStr_4545 as _SafeCls_3038).gender;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1758 = "_-V2B"
 * @identifier _SafeCls_3038 = "_-D13"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
