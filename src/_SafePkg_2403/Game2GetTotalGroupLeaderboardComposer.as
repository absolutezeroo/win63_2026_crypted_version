package _SafePkg_2403
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2GetTotalGroupLeaderboardComposer implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function Game2GetTotalGroupLeaderboardComposer(param1:int, param2:int, param3:int, param4:int, param5:int)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2);
         _SafeStr_4556.push(param3);
         _SafeStr_4556.push(param4);
         _SafeStr_4556.push(param5);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2403 = "_-T3"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
