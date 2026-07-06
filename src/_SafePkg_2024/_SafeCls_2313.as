package _SafePkg_2024
{
   import _SafePkg_2933._SafeCls_2932;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2313 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2313(param1:Function)
      {
         super(param1,_SafeCls_2932);
      }
      
      public function getParser() : _SafeCls_2932
      {
         return _SafeStr_4545 as _SafeCls_2932;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2313 = "_-R2u"
 * @identifier _SafeCls_2932 = "_-V28"
 * @identifier _SafePkg_2024 = "_-B2d"
 * @identifier _SafePkg_2933 = "_-L1G"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
