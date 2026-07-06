package _SafePkg_2093
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2CheckGameDirectoryStatusMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function Game2CheckGameDirectoryStatusMessageComposer()
      {
         super();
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
 * @identifier _SafePkg_2093 = "_-gv"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
