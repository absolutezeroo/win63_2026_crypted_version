package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2InArenaQueueMessageParser implements IMessageParser
   {
      
      private var _SafeStr_6812:int;
      
      public function Game2InArenaQueueMessageParser()
      {
         super();
      }
      
      public function get position() : int
      {
         return _SafeStr_6812;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6812 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_6812 = "_-Jo"
 */
