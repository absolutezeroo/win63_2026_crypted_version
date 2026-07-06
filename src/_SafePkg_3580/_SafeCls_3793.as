package _SafePkg_3580
{
   import _SafePkg_4205.ModifyCustomFilterResultMessageEventParser;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3793 extends MessageEvent implements IMessageEvent
   {
      
      public static const _SafeStr_10918:int = 0;
      
      public static const _SafeStr_10832:int = 1;
      
      public static const _SafeStr_11025:int = 3;
      
      public function _SafeCls_3793(param1:Function)
      {
         super(param1,ModifyCustomFilterResultMessageEventParser);
      }
      
      public function getParser() : ModifyCustomFilterResultMessageEventParser
      {
         return _SafeStr_4545 as ModifyCustomFilterResultMessageEventParser;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3793 = "_-O2s"
 * @identifier _SafePkg_3580 = "_-f11"
 * @identifier _SafePkg_4205 = "_-02q"
 * @identifier _SafeStr_4545 = "_-F2O"
 * @identifier _SafeStr_10832 = "_-C1j"
 * @identifier _SafeStr_10918 = "_-22S"
 * @identifier _SafeStr_11025 = "_-Yb"
 */
