package _SafePkg_2386
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2RequestFullStatusUpdateMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function Game2RequestFullStatusUpdateMessageComposer(param1:int)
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
 * @identifier _SafePkg_2386 = "_-Fi"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
