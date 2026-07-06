package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2StartingGameFailedMessageParser implements IMessageParser
   {
      
      public static const _SafeStr_11495:int = 1;
      
      public static const _SafeStr_10848:int = 2;
      
      private var _SafeStr_7389:int;
      
      public function Game2StartingGameFailedMessageParser()
      {
         super();
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_10848 = "_-UG"
 * @identifier _SafeStr_11495 = "_-6V"
 */
