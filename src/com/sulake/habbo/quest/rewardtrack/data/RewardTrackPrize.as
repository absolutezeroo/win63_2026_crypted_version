package com.sulake.habbo.quest.rewardtrack.data
{
   import _SafePkg_2623._SafeCls_4204;
   
   public class RewardTrackPrize
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_6611:int;
      
      private var _SafeStr_8575:int;
      
      private var _SafeStr_8800:String;
      
      private var _extraParams:String;
      
      private var _rewardAmount:int;
      
      private var _SafeStr_7937:Boolean;
      
      private var _SafeStr_6648:Boolean;
      
      private var _SafeStr_6961:Boolean;
      
      public function RewardTrackPrize(param1:_SafeCls_4204)
      {
         super();
         _SafeStr_4872 = param1.id;
         _SafeStr_6611 = param1.requiredPoints;
         _SafeStr_8575 = param1.productItemTypeId;
         _SafeStr_8800 = param1.rewardTypeId;
         _extraParams = param1.extraParams;
         _rewardAmount = param1.rewardAmount;
         _SafeStr_7937 = param1.premium;
         _SafeStr_6648 = param1.available;
         _SafeStr_6961 = param1.claimed;
      }
      
      public function isPremiumLocked(param1:RewardTrack) : Boolean
      {
         return _SafeStr_7937 && !param1.premium;
      }
      
      public function isAvailable(param1:RewardTrack) : Boolean
      {
         return !isPremiumLocked(param1) && hasEnoughPoints(param1);
      }
      
      public function hasEnoughPoints(param1:RewardTrack) : Boolean
      {
         return param1.points >= _SafeStr_6611;
      }
      
      public function isClaimable(param1:RewardTrack) : Boolean
      {
         return isAvailable(param1) && !_SafeStr_6961;
      }
      
      public function refreshAvailability(param1:RewardTrack) : void
      {
         _SafeStr_6648 = isAvailable(param1);
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get requiredPoints() : int
      {
         return _SafeStr_6611;
      }
      
      public function get productItemTypeId() : int
      {
         return _SafeStr_8575;
      }
      
      public function get rewardTypeId() : String
      {
         return _SafeStr_8800;
      }
      
      public function get extraParams() : String
      {
         return _extraParams;
      }
      
      public function get rewardAmount() : int
      {
         return _rewardAmount;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
      
      public function get available() : Boolean
      {
         return _SafeStr_6648;
      }
      
      public function get claimed() : Boolean
      {
         return _SafeStr_6961;
      }
      
      public function set claimed(param1:Boolean) : void
      {
         _SafeStr_6961 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4204 = "_-O2R"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6611 = "_-Mb"
 * @identifier _SafeStr_6648 = "_-22P"
 * @identifier _SafeStr_6961 = "_-714"
 * @identifier _SafeStr_7937 = "_-a2T"
 * @identifier _SafeStr_8575 = "_-92u"
 * @identifier _SafeStr_8800 = "_-K2l"
 */
