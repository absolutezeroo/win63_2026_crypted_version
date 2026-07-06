package _SafePkg_2462
{
   import _SafePkg_4040.Game2LeaderboardParser;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class Game2FriendsLeaderboardEvent extends MessageEvent
   {
      
      public function Game2FriendsLeaderboardEvent(param1:Function)
      {
         super(param1,Game2LeaderboardParser);
      }
      
      public function getParser() : Game2LeaderboardParser
      {
         return this._SafeStr_4545 as Game2LeaderboardParser;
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
