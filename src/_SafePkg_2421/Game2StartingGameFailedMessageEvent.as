package _SafePkg_2421
{
   import _SafePkg_4164.Game2StartingGameFailedMessageParser;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class Game2StartingGameFailedMessageEvent extends MessageEvent implements IMessageEvent
   {
      
      public function Game2StartingGameFailedMessageEvent(param1:Function)
      {
         super(param1,Game2StartingGameFailedMessageParser);
      }
      
      public function getParser() : Game2StartingGameFailedMessageParser
      {
         return this._SafeStr_4545 as Game2StartingGameFailedMessageParser;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2421 = "_-K2b"
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
