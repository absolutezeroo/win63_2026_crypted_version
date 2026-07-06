package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2AccountGameStatusMessageParser implements IMessageParser
   {
      
      private var _SafeStr_7618:int;
      
      private var _SafeStr_8462:int;
      
      private var _SafeStr_9890:int;
      
      public function Game2AccountGameStatusMessageParser()
      {
         super();
      }
      
      public function get gameTypeId() : int
      {
         return _SafeStr_7618;
      }
      
      public function get freeGamesLeft() : int
      {
         return _SafeStr_8462;
      }
      
      public function get gamesPlayedTotal() : int
      {
         return _SafeStr_9890;
      }
      
      public function get hasUnlimitedGames() : Boolean
      {
         return _SafeStr_8462 == -1;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7618 = param1.readInteger();
         _SafeStr_8462 = param1.readInteger();
         _SafeStr_9890 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_7618 = "_-Cv"
 * @identifier _SafeStr_8462 = "_-N1T"
 * @identifier _SafeStr_9890 = "_-pN"
 */
