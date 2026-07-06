package _SafePkg_1710
{
   import _SafePkg_2452._SafeCls_3857;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2998 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2998(param1:Function)
      {
         super(param1,_SafeCls_3857);
      }
      
      public function getParser() : _SafeCls_3857
      {
         return this._SafeStr_4545 as _SafeCls_3857;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2998 = "_-W2y"
 * @identifier _SafeCls_3857 = "_-92z"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
