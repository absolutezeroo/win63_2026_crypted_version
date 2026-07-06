package _SafePkg_2563
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class GetUserGameAchievementsMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_7618:int;
      
      public function GetUserGameAchievementsMessageComposer(param1:int)
      {
         super();
         _SafeStr_7618 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7618];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2563 = "_-fe"
 * @identifier _SafeStr_7618 = "_-Cv"
 */
