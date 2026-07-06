package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2228
   {
      
      public static const _SafeStr_11534:int = 0;
      
      public static const _SafeStr_10778:int = 1;
      
      public static const _SafeStr_10654:int = 2;
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_7860:String;
      
      private var _SafeStr_9179:String;
      
      private var _achievementScore:int;
      
      private var _SafeStr_9278:int;
      
      private var _SafeStr_8991:Boolean;
      
      private var _SafeStr_7720:Boolean;
      
      private var _SafeStr_9948:int;
      
      private var _SafeStr_7036:Array;
      
      private var _SafeStr_8946:int;
      
      private var _SafeStr_8995:Boolean;
      
      private var _SafeStr_9399:Boolean;
      
      private var _SafeStr_9260:int;
      
      private var _SafeStr_10280:int;
      
      private var _SafeStr_9906:int;
      
      private var _SafeStr_10235:Boolean;
      
      private var _SafeStr_10250:Boolean;
      
      private var _SafeStr_10023:int;
      
      private var _SafeStr_9928:int;
      
      private var _SafeStr_8352:Array;
      
      private var _SafeStr_10147:int = -1;
      
      public function _SafeCls_2228(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _SafeStr_7036 = [];
         _SafeStr_8352 = [];
         super();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _SafeStr_5551 = param1.readString();
         _SafeStr_7860 = param1.readString();
         _SafeStr_9179 = param1.readString();
         _achievementScore = param1.readInteger();
         _SafeStr_9278 = param1.readInteger();
         _SafeStr_8991 = param1.readBoolean();
         _SafeStr_7720 = param1.readBoolean();
         _SafeStr_9948 = param1.readByte();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7036.push(new _SafeCls_3623(param1));
            _loc3_++;
         }
         _SafeStr_8946 = param1.readInteger();
         _SafeStr_8995 = param1.readBoolean();
         _SafeStr_9399 = param1.readBoolean();
         _SafeStr_9260 = param1.readInteger();
         _SafeStr_10280 = param1.readInteger();
         _SafeStr_9906 = param1.readInteger();
         _SafeStr_10235 = param1.readBoolean();
         _SafeStr_10250 = param1.readBoolean();
         _SafeStr_10023 = param1.readInteger();
         _SafeStr_9928 = param1.readInteger();
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _SafeStr_8352.push(new _SafeCls_3034(param1.readByte(),param1.readInteger()));
            _loc3_++;
         }
         _SafeStr_10147 = param1.readInteger();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get isHidden() : Boolean
      {
         return _SafeStr_9399;
      }
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get creationDate() : String
      {
         return _SafeStr_9179;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function get friendCount() : int
      {
         return _SafeStr_9278;
      }
      
      public function get isFriend() : Boolean
      {
         return _SafeStr_8991;
      }
      
      public function get isFriendRequestSent() : Boolean
      {
         return _SafeStr_7720;
      }
      
      public function get onlineStatus() : int
      {
         return _SafeStr_9948;
      }
      
      public function get guilds() : Array
      {
         return _SafeStr_7036;
      }
      
      public function set isFriendRequestSent(param1:Boolean) : void
      {
         _SafeStr_7720 = param1;
      }
      
      public function get lastAccessSinceInSeconds() : int
      {
         return _SafeStr_8946;
      }
      
      public function get openProfileWindow() : Boolean
      {
         return _SafeStr_8995;
      }
      
      public function get accountLevel() : int
      {
         return _SafeStr_9260;
      }
      
      public function get starGemCount() : int
      {
         return _SafeStr_9906;
      }
      
      public function get totalBadges() : int
      {
         return _SafeStr_10023;
      }
      
      public function get achievementLevel() : int
      {
         return _SafeStr_9928;
      }
      
      public function get badgeRarityCounts() : Array
      {
         return _SafeStr_8352;
      }
      
      public function get totalBadgesRank() : int
      {
         return _SafeStr_10147;
      }
      
      public function getBadgeCountByRarityId(param1:int) : int
      {
         for each(var _loc2_ in _SafeStr_8352)
         {
            if(_loc2_.rarityId == param1)
            {
               return _loc2_.count;
            }
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2228 = "_-tk"
 * @identifier _SafeCls_3034 = "_-Wq"
 * @identifier _SafeCls_3623 = "_-Q17"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7036 = "_-zN"
 * @identifier _SafeStr_7720 = "_-G1c"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_8352 = "_-mx"
 * @identifier _SafeStr_8946 = "_-N2O"
 * @identifier _SafeStr_8991 = "_-a1B"
 * @identifier _SafeStr_8995 = "_-S18"
 * @identifier _SafeStr_9179 = "_-L1d"
 * @identifier _SafeStr_9260 = "_-51c"
 * @identifier _SafeStr_9278 = "_-qh"
 * @identifier _SafeStr_9399 = "_-X2l"
 * @identifier _SafeStr_9906 = "_-U6"
 * @identifier _SafeStr_9928 = "_-G20"
 * @identifier _SafeStr_9948 = "_-J2o"
 * @identifier _SafeStr_10023 = "_-eO"
 * @identifier _SafeStr_10147 = "_-X1d"
 * @identifier _SafeStr_10235 = "_-W1y"
 * @identifier _SafeStr_10250 = "_-221"
 * @identifier _SafeStr_10280 = "_-B1F"
 * @identifier _SafeStr_10654 = "_-kv"
 * @identifier _SafeStr_10778 = "_-I2A"
 * @identifier _SafeStr_11534 = "_-z"
 */
