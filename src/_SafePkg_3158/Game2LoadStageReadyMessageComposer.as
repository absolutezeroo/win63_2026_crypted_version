package _SafePkg_3158
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2LoadStageReadyMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function Game2LoadStageReadyMessageComposer(param1:int)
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
         _SafeStr_4556 = [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
