package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2PlayerData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLevelData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4289 implements IMessageParser
   {
      
      private var _SafeStr_6884:int;
      
      private var _SafeStr_7522:int;
      
      private var _numberOfTeams:int;
      
      private var _players:Array;
      
      private var _SafeStr_7809:GameLevelData;
      
      public function _SafeCls_4289()
      {
         super();
         _players = [];
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6884 = -1;
         _SafeStr_7522 = -1;
         _numberOfTeams = -1;
         for each(var _loc1_ in _players)
         {
            _loc1_.dispose();
         }
         _players = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:Game2PlayerData = null;
         _SafeStr_6884 = param1.readInteger();
         _SafeStr_7522 = param1.readInteger();
         _numberOfTeams = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new Game2PlayerData();
            _loc4_.parse(param1);
            _players.push(_loc4_);
            _loc3_++;
         }
         _SafeStr_7809 = new GameLevelData(param1);
         return true;
      }
      
      public function get gameType() : int
      {
         return _SafeStr_6884;
      }
      
      public function get fieldType() : int
      {
         return _SafeStr_7522;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get players() : Array
      {
         return _players;
      }
      
      public function get gameLevel() : GameLevelData
      {
         return _SafeStr_7809;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4289 = "_-u1F"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_6884 = "_-Y1G"
 * @identifier _SafeStr_7522 = "_-U2z"
 * @identifier _SafeStr_7809 = "_-G1y"
 */
