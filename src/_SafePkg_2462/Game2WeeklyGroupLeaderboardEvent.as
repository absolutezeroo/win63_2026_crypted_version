package _SafePkg_2462
{
   import _SafePkg_4040.Game2WeeklyGroupLeaderboardParser;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class Game2WeeklyGroupLeaderboardEvent extends MessageEvent
   {
      
      public function Game2WeeklyGroupLeaderboardEvent(param1:Function)
      {
         super(param1,Game2WeeklyGroupLeaderboardParser);
      }
      
      public function getParser() : Game2WeeklyGroupLeaderboardParser
      {
         return this._SafeStr_4545 as Game2WeeklyGroupLeaderboardParser;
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
