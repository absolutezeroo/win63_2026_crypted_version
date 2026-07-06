package _SafePkg_1716
{
   import _SafePkg_1714.SnowWarGameTokensMessageParser;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class SnowWarGameTokensMessageEvent extends MessageEvent implements IMessageEvent
   {
      
      public function SnowWarGameTokensMessageEvent(param1:Function)
      {
         super(param1,SnowWarGameTokensMessageParser);
      }
      
      public function getParser() : SnowWarGameTokensMessageParser
      {
         return this._SafeStr_4545 as SnowWarGameTokensMessageParser;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
