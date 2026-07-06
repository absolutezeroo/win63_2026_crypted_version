package _SafePkg_2093
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2GetAccountGameStatusMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function Game2GetAccountGameStatusMessageComposer(param1:int)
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
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2093 = "_-gv"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
