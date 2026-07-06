package com.sulake.habbo.quest.rewardtrack.data
{
   import _SafePkg_2623._SafeCls_2628;
   import _SafePkg_2623._SafeCls_4204;
   import _SafePkg_2623._SafeCls_4299;
   
   public class RewardTrack
   {
      
      private var _SafeStr_4872:String;
      
      private var _theme:String;
      
      private var _SafeStr_6600:int;
      
      private var _hasPremiumConfig:Boolean;
      
      private var _SafeStr_9545:Number;
      
      private var _SafeStr_9613:int;
      
      private var _SafeStr_9246:int;
      
      private var _SafeStr_8836:int;
      
      private var _SafeStr_7937:Boolean;
      
      private var _SafeStr_4819:Boolean;
      
      private var _SafeStr_8244:Boolean;
      
      private var _SafeStr_5990:Vector.<RewardTrackTask>;
      
      private var _prizes:Vector.<RewardTrackPrize>;
      
      public function RewardTrack(param1:_SafeCls_2628)
      {
         super();
         _SafeStr_4872 = param1.id;
         _theme = param1.theme;
         _SafeStr_6600 = param1.points;
         _hasPremiumConfig = param1.hasPremiumConfig;
         _SafeStr_9545 = param1.taskPointsBoost;
         _SafeStr_9613 = param1.instantPoints;
         _SafeStr_9246 = param1.costDiamonds;
         _SafeStr_8836 = param1.costCredits;
         _SafeStr_7937 = param1.premium;
         _SafeStr_4819 = param1.complete;
         _SafeStr_8244 = param1.premiumComplete;
         _SafeStr_5990 = new Vector.<RewardTrackTask>();
         for each(var _loc2_ in param1.tasks)
         {
            _SafeStr_5990.push(new RewardTrackTask(this,_loc2_));
         }
         _prizes = new Vector.<RewardTrackPrize>();
         for each(var _loc3_ in param1.prizes)
         {
            _prizes.push(new RewardTrackPrize(_loc3_));
         }
         refreshDerivedState();
      }
      
      public function updateProgress(param1:String, param2:int, param3:int) : RewardTrackTask
      {
         _SafeStr_6600 = param3;
         var _loc4_:RewardTrackTask = getTaskById(param1);
         if(_loc4_ != null)
         {
            _loc4_.progressCount = param2;
         }
         refreshDerivedState();
         return _loc4_;
      }
      
      public function markPrizeClaimed(param1:String) : RewardTrackPrize
      {
         var _loc2_:RewardTrackPrize = getPrizeById(param1);
         if(_loc2_ != null)
         {
            _loc2_.claimed = true;
         }
         refreshDerivedState();
         return _loc2_;
      }
      
      public function markPremiumPurchased(param1:int) : void
      {
         _SafeStr_7937 = true;
         _SafeStr_6600 = param1;
         refreshDerivedState();
      }
      
      public function refreshDerivedState() : void
      {
         for each(var _loc3_ in _prizes)
         {
            _loc3_.refreshAvailability(this);
         }
         var _loc2_:Boolean = true;
         var _loc1_:Boolean = true;
         for each(_loc3_ in _prizes)
         {
            if(!_loc3_.premium && !_loc3_.claimed)
            {
               _loc2_ = false;
            }
            if(_loc3_.premium && !_loc3_.claimed)
            {
               _loc1_ = false;
            }
         }
         _SafeStr_4819 = _loc2_;
         _SafeStr_8244 = !_hasPremiumConfig || _loc2_ && _loc1_;
      }
      
      public function getTaskById(param1:String) : RewardTrackTask
      {
         for each(var _loc2_ in _SafeStr_5990)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getPrizeById(param1:String) : RewardTrackPrize
      {
         for each(var _loc2_ in _prizes)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get completedTaskCount() : int
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_5990)
         {
            if(_loc1_.isComplete)
            {
               _loc2_ += 1;
            }
         }
         return _loc2_;
      }
      
      public function get totalTaskCount() : int
      {
         return _SafeStr_5990.length;
      }
      
      public function get claimedPrizeCount() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _prizes)
         {
            if(_loc2_.claimed)
            {
               _loc1_ += 1;
            }
         }
         return _loc1_;
      }
      
      public function get totalPrizeCount() : int
      {
         return _prizes.length;
      }
      
      public function get hasPremiumPrizes() : Boolean
      {
         for each(var _loc1_ in _prizes)
         {
            if(_loc1_.premium)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get hasPremiumTasks() : Boolean
      {
         for each(var _loc1_ in _SafeStr_5990)
         {
            if(_loc1_.premium)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get hasPremiumLevels() : Boolean
      {
         for each(var _loc1_ in _SafeStr_5990)
         {
            if(_loc1_.hasPremiumLevels)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get theme() : String
      {
         return _theme;
      }
      
      public function get points() : int
      {
         return _SafeStr_6600;
      }
      
      public function get hasPremiumConfig() : Boolean
      {
         return _hasPremiumConfig;
      }
      
      public function get taskPointsBoost() : Number
      {
         return _SafeStr_9545;
      }
      
      public function get instantPoints() : int
      {
         return _SafeStr_9613;
      }
      
      public function get costDiamonds() : int
      {
         return _SafeStr_9246;
      }
      
      public function get costCredits() : int
      {
         return _SafeStr_8836;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
      
      public function get complete() : Boolean
      {
         return _SafeStr_4819;
      }
      
      public function get premiumComplete() : Boolean
      {
         return _SafeStr_8244;
      }
      
      public function get tasks() : Vector.<RewardTrackTask>
      {
         return _SafeStr_5990;
      }
      
      public function get prizes() : Vector.<RewardTrackPrize>
      {
         return _prizes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2628 = "_-A1g"
 * @identifier _SafeCls_4204 = "_-O2R"
 * @identifier _SafeCls_4299 = "_-x0"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5990 = "_-4L"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_7937 = "_-a2T"
 * @identifier _SafeStr_8244 = "_-2y"
 * @identifier _SafeStr_8836 = "_-V2N"
 * @identifier _SafeStr_9246 = "_-d1H"
 * @identifier _SafeStr_9545 = "_-rF"
 * @identifier _SafeStr_9613 = "_-ke"
 */
