package _SafePkg_3158
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2GameChatMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_7787:String;
      
      public function Game2GameChatMessageComposer(param1:String)
      {
         super();
         _SafeStr_7787 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7787];
      }
      
      public function dispose() : void
      {
         _SafeStr_7787 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_7787 = "_-R2C"
 */
