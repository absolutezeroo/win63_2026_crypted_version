package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2UserBlockedMessageParser implements IMessageParser
   {
      
      private var _SafeStr_7821:int;
      
      public function Game2UserBlockedMessageParser()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7821 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7821 = param1.readInteger();
         return true;
      }
      
      public function get playerBlockLength() : int
      {
         return _SafeStr_7821;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_7821 = "_-A2i"
 */
