package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4484
   {
      
      public static var _SafeStr_11262:int = 0;
      
      public static var _SafeStr_11691:int = 1;
      
      public static var _SafeStr_11170:int = 2;
      
      public static var _SafeStr_6291:int = 0;
      
      public static var _SafeStr_9555:int = 1;
      
      private var _items:Array;
      
      private var _SafeStr_8833:String;
      
      private var _SafeStr_9520:String;
      
      private var _SafeStr_9297:int;
      
      private var _SafeStr_9523:int;
      
      private var _SafeStr_8928:int;
      
      private var _SafeStr_8434:_SafeCls_4507;
      
      private var _SafeStr_8761:_SafeCls_4507;
      
      private var _SafeStr_9007:Number;
      
      private var _SafeStr_8503:Number;
      
      private var _status:int;
      
      private var _SafeStr_5515:CollectibleItemClaim;
      
      private var _SafeStr_5492:CollectibleItemClaim;
      
      private var _SafeStr_7013:int;
      
      private var _SafeStr_6101:int;
      
      private var _SafeStr_6136:int;
      
      public function _SafeCls_4484(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_4507 = null;
         _SafeStr_6101 = _SafeStr_6291;
         _SafeStr_6136 = _SafeStr_6291;
         super();
         var _loc6_:int = param1.readInteger();
         _items = [];
         _SafeStr_7013 = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc6_)
         {
            _loc2_ = new _SafeCls_4507(param1);
            _items.push(_loc2_);
            if(_loc2_.amount > 0)
            {
               _SafeStr_7013 += 1;
            }
            _loc3_++;
         }
         _SafeStr_8833 = param1.readString();
         _SafeStr_9520 = param1.readString();
         _SafeStr_9297 = param1.readInteger();
         _SafeStr_9523 = param1.readInteger();
         _SafeStr_8928 = param1.readInteger();
         var _loc4_:Boolean = param1.readBoolean();
         if(_loc4_)
         {
            _SafeStr_8434 = new _SafeCls_4507(param1);
         }
         var _loc5_:Boolean = param1.readBoolean();
         if(_loc5_)
         {
            _SafeStr_8761 = new _SafeCls_4507(param1);
         }
         _SafeStr_9007 = param1.readLong();
         _SafeStr_8503 = param1.readLong();
         _status = param1.readShort();
         if(_loc4_)
         {
            _SafeStr_5515 = new CollectibleItemClaim(param1);
         }
         if(_loc5_)
         {
            _SafeStr_5492 = new CollectibleItemClaim(param1);
         }
      }
      
      public function get items() : Array
      {
         return _items;
      }
      
      public function get collectionId() : String
      {
         return _SafeStr_8833;
      }
      
      public function get collectionName() : String
      {
         return _SafeStr_9520;
      }
      
      public function get collectionScore() : int
      {
         return _SafeStr_9297;
      }
      
      public function get collectionTotalScore() : int
      {
         return _SafeStr_9523;
      }
      
      public function get collectionBoostScore() : int
      {
         return _SafeStr_8928;
      }
      
      public function get bonusItem() : _SafeCls_4507
      {
         return _SafeStr_8434;
      }
      
      public function get rewardItem() : _SafeCls_4507
      {
         return _SafeStr_8761;
      }
      
      public function get releasedTime() : Number
      {
         return _SafeStr_9007;
      }
      
      public function get snapshotTime() : Number
      {
         return _SafeStr_8503;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get bonusItemClaim() : CollectibleItemClaim
      {
         return _SafeStr_5515;
      }
      
      public function get rewardItemClaim() : CollectibleItemClaim
      {
         return _SafeStr_5492;
      }
      
      public function get collectedItemCount() : int
      {
         return _SafeStr_7013;
      }
      
      public function get totalItemCount() : int
      {
         return _items.length;
      }
      
      public function get progressPercentage() : int
      {
         return collectedItemCount * 100 / totalItemCount;
      }
      
      public function get claimingBonusStatus() : int
      {
         return _SafeStr_6101;
      }
      
      public function get claimingRewardStatus() : int
      {
         return _SafeStr_6136;
      }
      
      public function claimRewardAwaiting() : void
      {
         _SafeStr_6136 = _SafeStr_9555;
      }
      
      public function claimBonusAwaiting() : void
      {
         _SafeStr_6101 = _SafeStr_9555;
      }
      
      public function claimRewardFinished(param1:Boolean) : void
      {
         _SafeStr_6136 = _SafeStr_6291;
         if(param1)
         {
            rewardItemClaim.claimedAmount += 1;
         }
      }
      
      public function claimBonusFinished(param1:Boolean) : void
      {
         _SafeStr_6101 = _SafeStr_6291;
         if(param1)
         {
            bonusItemClaim.claimedAmount += 1;
         }
      }
      
      public function get hasRewardItem() : Boolean
      {
         return _SafeStr_8761 != null;
      }
      
      public function get hasBonusItem() : Boolean
      {
         return _SafeStr_8434 != null;
      }
      
      public function get rewardClaimed() : Boolean
      {
         return hasRewardItem && _SafeStr_5492 != null && (_SafeStr_5492.claimedAmount > 0 && _SafeStr_5492.claimedAmount >= _SafeStr_5492.claimLimit || _SafeStr_6136 == _SafeCls_4484._SafeStr_9555);
      }
      
      public function get bonusClaimed() : Boolean
      {
         return hasBonusItem && _SafeStr_5515 != null && (_SafeStr_5515.claimedAmount > 0 && _SafeStr_5515.claimedAmount >= _SafeStr_5515.claimLimit || _SafeStr_6101 != _SafeCls_4484._SafeStr_6291);
      }
      
      public function get canClaimReward() : Boolean
      {
         return hasRewardItem && _SafeStr_5492 != null && _SafeStr_5492.status == CollectibleItemClaim._SafeStr_10261 && !rewardClaimed && _SafeStr_5492.claimedAmount < _SafeStr_5492.claimLimit && _SafeStr_6136 == _SafeCls_4484._SafeStr_6291;
      }
      
      public function get canClaimBonus() : Boolean
      {
         return hasBonusItem && _SafeStr_5515 != null && _SafeStr_5515.status == CollectibleItemClaim._SafeStr_10261 && !bonusClaimed && _SafeStr_5515.claimedAmount < _SafeStr_5515.claimLimit && _SafeStr_6101 == _SafeCls_4484._SafeStr_6291;
      }
      
      public function isBonusSnapshotPassed() : Boolean
      {
         return _SafeStr_8503 < new Date().time;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4484 = "_-81z"
 * @identifier _SafeCls_4507 = "_-LA"
 * @identifier _SafeStr_5492 = "_-C9"
 * @identifier _SafeStr_5515 = "_-4p"
 * @identifier _SafeStr_6101 = "_-A2m"
 * @identifier _SafeStr_6136 = "_-Ru"
 * @identifier _SafeStr_6291 = "_-y1x"
 * @identifier _SafeStr_7013 = "_-W2u"
 * @identifier _SafeStr_8434 = "_-02i"
 * @identifier _SafeStr_8503 = "_-U1s"
 * @identifier _SafeStr_8761 = "_-S24"
 * @identifier _SafeStr_8833 = "_-u1M"
 * @identifier _SafeStr_8928 = "_-e1p"
 * @identifier _SafeStr_9007 = "_-61Y"
 * @identifier _SafeStr_9297 = "_-O1q"
 * @identifier _SafeStr_9520 = "_-m1T"
 * @identifier _SafeStr_9523 = "_-32V"
 * @identifier _SafeStr_9555 = "_-j1R"
 * @identifier _SafeStr_10261 = "_-f1r"
 * @identifier _SafeStr_11170 = "_-Cy"
 * @identifier _SafeStr_11262 = "_-q"
 * @identifier _SafeStr_11691 = "_-C1d"
 */
