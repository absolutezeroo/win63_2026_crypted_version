package _SafePkg_2403
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class GetWeeklyGameRewardWinnersComposer implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function GetWeeklyGameRewardWinnersComposer(param1:int)
      {
         super();
         _SafeStr_4556.push(param1);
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
