package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2GameResult;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2SnowWarGameStats;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2TeamScoreData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4444 implements IMessageParser
   {
      
      private var _SafeStr_7773:int;
      
      private var _teams:Array;
      
      private var _teamScores:Array;
      
      private var _SafeStr_8848:Game2SnowWarGameStats;
      
      private var _SafeStr_6782:Game2GameResult;
      
      public function _SafeCls_4444()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7773 = -1;
         _teams = [];
         _teamScores = [];
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7773 = param1.readInteger();
         _SafeStr_6782 = new Game2GameResult(param1);
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _teams.push(new Game2TeamScoreData(param1));
            _loc3_++;
         }
         _SafeStr_8848 = new Game2SnowWarGameStats(param1);
         return true;
      }
      
      public function get timeToNextState() : int
      {
         return _SafeStr_7773;
      }
      
      public function get teams() : Array
      {
         return _teams;
      }
      
      public function get teamScores() : Array
      {
         return _teamScores;
      }
      
      public function get gameResult() : Game2GameResult
      {
         return _SafeStr_6782;
      }
      
      public function get generalStats() : Game2SnowWarGameStats
      {
         return _SafeStr_8848;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4444 = "_-52z"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_6782 = "_-A1V"
 * @identifier _SafeStr_7773 = "_-uC"
 * @identifier _SafeStr_8848 = "_-iM"
 */
