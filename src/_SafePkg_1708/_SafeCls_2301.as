package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_3159;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2301 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2301(param1:Function)
      {
         super(param1,_SafeCls_3159);
      }
      
      public function get clubLevel() : int
      {
         return (this._SafeStr_4545 as _SafeCls_3159).clubLevel;
      }
      
      public function get securityLevel() : int
      {
         return (this._SafeStr_4545 as _SafeCls_3159).securityLevel;
      }
      
      public function get isAmbassador() : Boolean
      {
         return (this._SafeStr_4545 as _SafeCls_3159).isAmbassador;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafeCls_3159 = "_-q1w"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
