package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2StartCounterMessageParser implements IMessageParser
   {
      
      private var _SafeStr_9183:int;
      
      public function Game2StartCounterMessageParser()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9183 = param1.readInteger();
         return true;
      }
      
      public function get countDownLength() : int
      {
         return _SafeStr_9183;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_9183 = "_-N2I"
 */
