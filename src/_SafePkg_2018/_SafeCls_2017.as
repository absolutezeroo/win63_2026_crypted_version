package _SafePkg_2018
{
   import _SafePkg_2152._SafeCls_2151;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2017 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2017(param1:Function)
      {
         super(param1,_SafeCls_2151);
      }
      
      public function getParser() : _SafeCls_2151
      {
         return _SafeStr_4545 as _SafeCls_2151;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2017 = "_-1x"
 * @identifier _SafeCls_2151 = "_-52R"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
