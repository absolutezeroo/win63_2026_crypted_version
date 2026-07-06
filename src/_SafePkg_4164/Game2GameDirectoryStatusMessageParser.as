package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2GameDirectoryStatusMessageParser implements IMessageParser
   {
      
      public static const _SafeStr_11578:int = 0;
      
      public static const _SafeStr_11239:int = 1;
      
      public static const _SafeStr_11102:int = 2;
      
      public static const _SafeStr_11663:int = 3;
      
      private var _status:int;
      
      private var _SafeStr_9910:int;
      
      private var _SafeStr_9061:int;
      
      private var _SafeStr_8462:int;
      
      public function Game2GameDirectoryStatusMessageParser()
      {
         super();
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get blockLength() : int
      {
         return _SafeStr_9910;
      }
      
      public function get gamesPlayed() : int
      {
         return _SafeStr_9061;
      }
      
      public function get freeGamesLeft() : int
      {
         return _SafeStr_8462;
      }
      
      public function get hasUnlimitedGames() : Boolean
      {
         return _SafeStr_8462 == -1;
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _status = param1.readInteger();
         _SafeStr_9910 = param1.readInteger();
         _SafeStr_9061 = param1.readInteger();
         _SafeStr_8462 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_8462 = "_-N1T"
 * @identifier _SafeStr_9061 = "_-X2z"
 * @identifier _SafeStr_9910 = "_-52s"
 * @identifier _SafeStr_11102 = "_-L1S"
 * @identifier _SafeStr_11239 = "_-k1q"
 * @identifier _SafeStr_11578 = "_-W2I"
 * @identifier _SafeStr_11663 = "_-u1n"
 */
