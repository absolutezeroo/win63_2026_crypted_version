package com.sulake.habbo.quest.rewardtrack.data
{
   import _SafePkg_2623._SafeCls_4391;
   import _SafePkg_2623._SafeCls_4299;
   
   public class RewardTrackTask
   {
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_7459:String;
      
      private var _SafeStr_6705:String;
      
      private var _SafeStr_6082:int;
      
      private var _SafeStr_7937:Boolean;
      
      private var _levels:Vector.<RewardTrackTaskLevel>;
      
      public function RewardTrackTask(param1:RewardTrack, param2:_SafeCls_4299)
      {
         super();
         _SafeStr_4821 = param1;
         _SafeStr_4872 = param2.id;
         _SafeStr_7459 = param2.actionType;
         _SafeStr_6705 = param2.parameter;
         _SafeStr_6082 = param2.progressCount;
         _SafeStr_7937 = param2.premium;
         _levels = new Vector.<RewardTrackTaskLevel>();
         for each(var _loc3_ in param2.taskRewards)
         {
            _levels.push(new RewardTrackTaskLevel(_loc3_));
         }
      }
      
      public function get isComplete() : Boolean
      {
         for each(var _loc1_ in _levels)
         {
            if(_SafeStr_6082 < _loc1_.requiredCount)
            {
               return false;
            }
         }
         return true;
      }
      
      public function get hasProgress() : Boolean
      {
         return _SafeStr_6082 > 0;
      }
      
      public function get activeLevelIndex() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _levels.length)
         {
            if(_SafeStr_6082 < _levels[_loc1_].requiredCount)
            {
               return _loc1_;
            }
            _loc1_ += 1;
         }
         return _levels.length - 1;
      }
      
      public function get activeLevel() : RewardTrackTaskLevel
      {
         return _levels[activeLevelIndex];
      }
      
      public function progressRatioFor(param1:RewardTrackTaskLevel) : Number
      {
         if(param1.requiredCount <= 0)
         {
            return 1;
         }
         return Math.max(0,Math.min(1,_SafeStr_6082 / param1.requiredCount));
      }
      
      public function get hasPremiumLevels() : Boolean
      {
         for each(var _loc1_ in _levels)
         {
            if(_loc1_.premium)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get track() : RewardTrack
      {
         return _SafeStr_4821;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get actionType() : String
      {
         return _SafeStr_7459;
      }
      
      public function get parameter() : String
      {
         return _SafeStr_6705;
      }
      
      public function get progressCount() : int
      {
         return _SafeStr_6082;
      }
      
      public function set progressCount(param1:int) : void
      {
         _SafeStr_6082 = param1;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
      
      public function get levels() : Vector.<RewardTrackTaskLevel>
      {
         return _levels;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4299 = "_-x0"
 * @identifier _SafeCls_4391 = "_-m1O"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6082 = "_-Ip"
 * @identifier _SafeStr_6705 = "_-yx"
 * @identifier _SafeStr_7459 = "_-Z20"
 * @identifier _SafeStr_7937 = "_-a2T"
 */
