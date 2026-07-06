package _SafePkg_3580
{
   import _SafePkg_4205.GetCustomFilterResultMessageEventParser;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3579 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3579(param1:Function)
      {
         super(param1,GetCustomFilterResultMessageEventParser);
      }
      
      public function getParser() : GetCustomFilterResultMessageEventParser
      {
         return _SafeStr_4545 as GetCustomFilterResultMessageEventParser;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3579 = "_-L1u"
 * @identifier _SafePkg_3580 = "_-f11"
 * @identifier _SafePkg_4205 = "_-02q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
