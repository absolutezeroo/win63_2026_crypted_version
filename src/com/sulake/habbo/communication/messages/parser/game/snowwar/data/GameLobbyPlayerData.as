package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class GameLobbyPlayerData
   {
      
      public static var _SafeStr_10195:Function = comparePlayersByTotalScore;
      
      public static var _SafeStr_8784:Function = comparePlayersBySkillLevel;
      
      private var _SafeStr_5971:int;
      
      private var _name:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_9381:int;
      
      private var _SafeStr_9238:int;
      
      private var _SafeStr_9356:int;
      
      private var _SafeStr_8962:int;
      
      public function GameLobbyPlayerData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5971 = param1.readInteger();
         _name = param1.readString();
         _SafeStr_5551 = param1.readString();
         _SafeStr_4645 = param1.readString();
         _SafeStr_9381 = param1.readInteger();
         _SafeStr_9238 = param1.readInteger();
         _SafeStr_9356 = param1.readInteger();
         _SafeStr_8962 = param1.readInteger();
      }
      
      private static function comparePlayersByTotalScore(param1:GameLobbyPlayerData, param2:GameLobbyPlayerData) : Number
      {
         var _loc3_:int = param1.totalScore;
         var _loc4_:int = param2.totalScore;
         if(_loc3_ < _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
      
      private static function comparePlayersBySkillLevel(param1:GameLobbyPlayerData, param2:GameLobbyPlayerData) : Number
      {
         var _loc4_:int = param1.skillLevel;
         var _loc3_:int = param2.skillLevel;
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ == _loc3_)
         {
            return 0;
         }
         return -1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_9381;
      }
      
      public function get skillLevel() : int
      {
         return _SafeStr_9238;
      }
      
      public function get totalScore() : int
      {
         return _SafeStr_9356;
      }
      
      public function get scoreToNextLevel() : int
      {
         return _SafeStr_8962;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_8784 = "_-nC"
 * @identifier _SafeStr_8962 = "_-j3"
 * @identifier _SafeStr_9238 = "_-61e"
 * @identifier _SafeStr_9356 = "_-fc"
 * @identifier _SafeStr_9381 = "_-L2J"
 * @identifier _SafeStr_10195 = "_-02y"
 */
