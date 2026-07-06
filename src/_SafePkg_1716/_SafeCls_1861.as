package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_2408;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1861 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1861(param1:Function)
      {
         super(param1,_SafeCls_2408);
      }
      
      public function getParser() : _SafeCls_2408
      {
         return _SafeStr_4545 as _SafeCls_2408;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1861 = "_-Y24"
 * @identifier _SafeCls_2408 = "_-91v"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
