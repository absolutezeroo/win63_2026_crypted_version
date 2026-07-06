package _SafePkg_1710
{
   import _SafePkg_2452._SafeCls_3788;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2528 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2528(param1:Function)
      {
         super(param1,_SafeCls_3788);
      }
      
      public function getParser() : _SafeCls_3788
      {
         return this._SafeStr_4545 as _SafeCls_3788;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2528 = "_-d1E"
 * @identifier _SafeCls_3788 = "_-Ym"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
