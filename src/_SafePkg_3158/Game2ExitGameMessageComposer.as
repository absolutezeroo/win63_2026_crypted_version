package _SafePkg_3158
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class Game2ExitGameMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_9343:Boolean;
      
      public function Game2ExitGameMessageComposer(param1:Boolean = true)
      {
         super();
         _SafeStr_9343 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9343];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_9343 = "_-E1a"
 */
