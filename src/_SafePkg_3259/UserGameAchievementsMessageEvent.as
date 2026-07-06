package _SafePkg_3259
{
   import _SafePkg_3055.UserGameAchievementsMessageParser;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class UserGameAchievementsMessageEvent extends MessageEvent implements IMessageEvent
   {
      
      public function UserGameAchievementsMessageEvent(param1:Function)
      {
         super(param1,UserGameAchievementsMessageParser);
      }
      
      public function getParser() : UserGameAchievementsMessageParser
      {
         return this._SafeStr_4545 as UserGameAchievementsMessageParser;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3055 = "_-G1W"
 * @identifier _SafePkg_3259 = "_-72q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
