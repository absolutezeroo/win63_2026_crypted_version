package _SafePkg_1710
{
   import _SafePkg_2452._SafeCls_4335;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3268 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3268(param1:Function)
      {
         super(param1,_SafeCls_4335);
      }
      
      public function getParser() : _SafeCls_4335
      {
         return this._SafeStr_4545 as _SafeCls_4335;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3268 = "_-z1H"
 * @identifier _SafeCls_4335 = "_-R1M"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
