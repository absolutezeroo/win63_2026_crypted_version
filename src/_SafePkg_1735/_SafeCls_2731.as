package _SafePkg_1735
{
   import _SafePkg_2524._SafeCls_3536;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2731 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2731(param1:Function)
      {
         super(param1,_SafeCls_3536);
      }
      
      public function getParser() : _SafeCls_3536
      {
         return _SafeStr_4545 as _SafeCls_3536;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2731 = "_-52u"
 * @identifier _SafeCls_3536 = "_-T1I"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
