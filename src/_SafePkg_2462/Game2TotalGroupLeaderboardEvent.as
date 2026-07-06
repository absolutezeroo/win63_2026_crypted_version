package _SafePkg_2462
{
   import _SafePkg_4040.Game2GroupLeaderboardParser;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class Game2TotalGroupLeaderboardEvent extends MessageEvent
   {
      
      public function Game2TotalGroupLeaderboardEvent(param1:Function)
      {
         super(param1,Game2GroupLeaderboardParser);
      }
      
      public function getParser() : Game2GroupLeaderboardParser
      {
         return this._SafeStr_4545 as Game2GroupLeaderboardParser;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2462 = "_-SR"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
