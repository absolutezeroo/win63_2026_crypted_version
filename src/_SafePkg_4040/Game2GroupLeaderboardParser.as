package _SafePkg_4040
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2GroupLeaderboardParser implements IMessageParser
   {
      
      private var _SafeStr_7618:int;
      
      private var _SafeStr_7279:Array;
      
      private var _SafeStr_6380:int;
      
      private var _SafeStr_7524:int;
      
      public function Game2GroupLeaderboardParser()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7618 = -1;
         _SafeStr_7279 = null;
         _SafeStr_6380 = -1;
         _SafeStr_7524 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7279 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7279.push(new _SafeCls_4320(param1));
            _loc3_++;
         }
         _SafeStr_6380 = param1.readInteger();
         _SafeStr_7618 = param1.readInteger();
         _SafeStr_7524 = param1.readInteger();
         return true;
      }
      
      public function get gameTypeId() : int
      {
         return _SafeStr_7618;
      }
      
      public function get leaderboard() : Array
      {
         return _SafeStr_7279;
      }
      
      public function get totalListSize() : int
      {
         return _SafeStr_6380;
      }
      
      public function get favouriteGroupId() : int
      {
         return _SafeStr_7524;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4320 = "_-t1I"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_6380 = "_-017"
 * @identifier _SafeStr_7279 = "_-tZ"
 * @identifier _SafeStr_7524 = "_-YS"
 * @identifier _SafeStr_7618 = "_-Cv"
 */
