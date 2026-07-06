package _SafePkg_2005
{
   import _SafePkg_2166._SafeCls_2243;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2027 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2027(param1:Function)
      {
         super(param1,_SafeCls_2243);
      }
      
      public function getParser() : _SafeCls_2243
      {
         return _SafeStr_4545 as _SafeCls_2243;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2027 = "_-HH"
 * @identifier _SafeCls_2243 = "_-Ui"
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafePkg_2166 = "_-6a"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
