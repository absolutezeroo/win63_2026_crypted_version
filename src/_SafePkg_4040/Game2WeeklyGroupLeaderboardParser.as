package _SafePkg_4040
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class Game2WeeklyGroupLeaderboardParser extends Game2LeaderboardParser
   {
      
      private var _SafeStr_7611:int;
      
      private var _SafeStr_7933:int;
      
      private var _SafeStr_7825:int;
      
      private var _SafeStr_8052:int;
      
      private var _SafeStr_7597:int;
      
      private var _SafeStr_7524:int;
      
      public function Game2WeeklyGroupLeaderboardParser()
      {
         super();
      }
      
      public function get year() : int
      {
         return _SafeStr_7611;
      }
      
      public function get week() : int
      {
         return _SafeStr_7933;
      }
      
      public function get maxOffset() : int
      {
         return _SafeStr_7825;
      }
      
      public function get currentOffset() : int
      {
         return _SafeStr_8052;
      }
      
      public function get minutesUntilReset() : int
      {
         return _SafeStr_7597;
      }
      
      public function get favouriteGroupId() : int
      {
         return _SafeStr_7524;
      }
      
      override public function flush() : Boolean
      {
         _SafeStr_7611 = -1;
         _SafeStr_7933 = -1;
         _SafeStr_7825 = -1;
         _SafeStr_8052 = -1;
         _SafeStr_7597 = -1;
         _SafeStr_7524 = -1;
         return super.flush();
      }
      
      override public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7611 = param1.readInteger();
         _SafeStr_7933 = param1.readInteger();
         _SafeStr_7825 = param1.readInteger();
         _SafeStr_8052 = param1.readInteger();
         _SafeStr_7597 = param1.readInteger();
         super.parse(param1);
         _SafeStr_7524 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_7524 = "_-YS"
 * @identifier _SafeStr_7597 = "_-zi"
 * @identifier _SafeStr_7611 = "_-O1A"
 * @identifier _SafeStr_7825 = "_-p1"
 * @identifier _SafeStr_7933 = "_-G2k"
 * @identifier _SafeStr_8052 = "_-Y3"
 */
