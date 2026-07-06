package com.sulake.habbo.quest.rewardtrack.view.prizes
{
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackPrize;
   
   public class RewardTrackPrizeLayout
   {
      
      private static const PAGE_BOUNDARY_EPSILON:Number = 0.0001;
      
      private var _visibleWidth:int;
      
      private var _prizeWidth:int;
      
      private var _SafeStr_8361:int;
      
      private var _SafeStr_8746:Number;
      
      private var _SafeStr_8828:Number;
      
      private var _SafeStr_7211:int = 1;
      
      private var _distancePerPoint:Number = 1;
      
      private var _SafeStr_8500:int = 1;
      
      private var _SafeStr_9112:int;
      
      public function RewardTrackPrizeLayout()
      {
         super();
      }
      
      public function rebuild(param1:RewardTrack, param2:int, param3:int, param4:int) : void
      {
         _visibleWidth = param2;
         _prizeWidth = param3;
         _SafeStr_8361 = param4;
         _SafeStr_8746 = _prizeWidth / 2 + _SafeStr_8361;
         _SafeStr_9112 = findMinRequiredPoints(param1.prizes);
         var _loc6_:int = findMinimumGap(param1.prizes);
         var _loc5_:int = findMaxRequiredPoints(param1.prizes);
         if(_loc6_ <= 0)
         {
            _loc6_ = Math.max(1,_loc5_);
         }
         _distancePerPoint = (_prizeWidth + _SafeStr_8361) / _loc6_;
         if(_distancePerPoint <= 0)
         {
            _distancePerPoint = 1;
         }
         _SafeStr_7211 = calculatePagePointSpan(_distancePerPoint,_loc6_);
         _distancePerPoint = findMaxDistancePerPoint(_distancePerPoint,_SafeStr_7211);
         _SafeStr_8828 = zeroOffsetFor(_distancePerPoint);
         _SafeStr_8500 = calculatePageCount(param1.prizes);
      }
      
      public function xForPoints(param1:int, param2:int) : Number
      {
         var _loc3_:int = Math.max(0,param2 * _SafeStr_7211);
         return _SafeStr_8828 + (param1 - _loc3_) * _distancePerPoint;
      }
      
      public function pageForPoints(param1:int) : int
      {
         var _loc2_:int = pageForPointSpan(param1,_SafeStr_7211);
         return Math.max(0,Math.min(_SafeStr_8500 - 1,_loc2_));
      }
      
      private function calculatePageCount(param1:Vector.<RewardTrackPrize>) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in param1)
         {
            _loc2_ = Math.max(_loc2_,pageForPointSpan(_loc3_.requiredPoints,_SafeStr_7211));
         }
         return Math.max(1,_loc2_ + 1);
      }
      
      private function pageForPointSpan(param1:int, param2:int) : int
      {
         if(param1 <= 0)
         {
            return 0;
         }
         return Math.max(0,int(Math.ceil((param1 - 0.0001) / param2)) - 1);
      }
      
      private function zeroOffsetFor(param1:Number) : Number
      {
         return Math.max(0,_SafeStr_8746 - _SafeStr_9112 * param1);
      }
      
      private function usableWidthFor(param1:Number) : Number
      {
         return Math.max(1,_visibleWidth - _SafeStr_8746 - zeroOffsetFor(param1));
      }
      
      private function calculatePagePointSpan(param1:Number, param2:int) : int
      {
         var _loc3_:int = Math.max(1,int(Math.floor(usableWidthFor(param1) / param1 / param2)));
         return Math.max(1,_loc3_ * param2);
      }
      
      private function findMaxDistancePerPoint(param1:Number, param2:int) : Number
      {
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:Number = param1;
         var _loc3_:Number = param1;
         _loc5_ = 0;
         while(_loc5_ < 32)
         {
            _loc3_ *= 2;
            if(!pagePointSpanFits(_loc3_,param2))
            {
               break;
            }
            _loc4_ = _loc3_;
            _loc5_ += 1;
         }
         _loc5_ = 0;
         while(_loc5_ < 24)
         {
            _loc6_ = (_loc4_ + _loc3_) / 2;
            if(pagePointSpanFits(_loc6_,param2))
            {
               _loc4_ = _loc6_;
            }
            else
            {
               _loc3_ = _loc6_;
            }
            _loc5_ += 1;
         }
         return _loc4_;
      }
      
      private function pagePointSpanFits(param1:Number, param2:int) : Boolean
      {
         return param2 * param1 <= usableWidthFor(param1) + 0.0001;
      }
      
      private function findMinimumGap(param1:Vector.<RewardTrackPrize>) : int
      {
         var _loc3_:int = findMinimumGapForPremium(param1,false);
         var _loc2_:int = findMinimumGapForPremium(param1,true);
         if(_loc3_ <= 0)
         {
            return _loc2_;
         }
         if(_loc2_ <= 0)
         {
            return _loc3_;
         }
         return Math.min(_loc3_,_loc2_);
      }
      
      private function findMinimumGapForPremium(param1:Vector.<RewardTrackPrize>, param2:Boolean) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = -1;
         var _loc5_:int = 0;
         for each(var _loc6_ in param1)
         {
            if(_loc6_.premium == param2)
            {
               if(_loc3_ != -1)
               {
                  _loc4_ = _loc6_.requiredPoints - _loc3_;
                  if(_loc4_ > 0 && (_loc5_ == 0 || _loc4_ < _loc5_))
                  {
                     _loc5_ = _loc4_;
                  }
               }
               _loc3_ = _loc6_.requiredPoints;
            }
         }
         return _loc5_;
      }
      
      private function findMinRequiredPoints(param1:Vector.<RewardTrackPrize>) : int
      {
         var _loc2_:int = -1;
         for each(var _loc3_ in param1)
         {
            if(_loc2_ == -1 || _loc3_.requiredPoints < _loc2_)
            {
               _loc2_ = _loc3_.requiredPoints;
            }
         }
         return Math.max(0,_loc2_);
      }
      
      private function findMaxRequiredPoints(param1:Vector.<RewardTrackPrize>) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in param1)
         {
            _loc2_ = Math.max(_loc2_,_loc3_.requiredPoints);
         }
         return _loc2_;
      }
      
      public function get pageCount() : int
      {
         return _SafeStr_8500;
      }
      
      public function get distancePerPoint() : Number
      {
         return _distancePerPoint;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7211 = "_-TX"
 * @identifier _SafeStr_8361 = "_-c1a"
 * @identifier _SafeStr_8500 = "_-71m"
 * @identifier _SafeStr_8746 = "_-K5"
 * @identifier _SafeStr_8828 = "_-R2b"
 * @identifier _SafeStr_9112 = "_-ja"
 */
