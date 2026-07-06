package com.sulake.habbo.quest.rewardtrack.view.prizes
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.utils.WindowUtils;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackPrize;
   import com.sulake.habbo.quest.rewardtrack.view.progress.RewardTrackMainProgressBarView;
   import flash.utils.Dictionary;
   
   public class RewardTrackPrizeTrackView implements _SafeCls_47
   {
      
      private static const MIN_PRIZE_SPACING:int = 15;
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _content:_SafeCls_1828;
      
      private var _SafeStr_8235:_SafeCls_1828;
      
      private var _SafeStr_7779:_SafeCls_1828;
      
      private var _SafeStr_7038:_SafeCls_1828;
      
      private var _SafeStr_7239:_SafeCls_1828;
      
      private var _SafeStr_7115:_SafeCls_1828;
      
      private var _SafeStr_6787:IRegionWindow;
      
      private var _SafeStr_6684:IRegionWindow;
      
      private var _SafeStr_7466:_SafeCls_1828;
      
      private var _SafeStr_7300:_SafeCls_1828;
      
      private var _layout:RewardTrackPrizeLayout;
      
      private var _SafeStr_5984:RewardTrackMainProgressBarView;
      
      private var _SafeStr_7361:Vector.<RewardTrackPrizeView>;
      
      private var _SafeStr_7185:Vector.<RewardTrackPrizeView>;
      
      private var _SafeStr_6381:Vector.<RewardTrackPrizeView>;
      
      private var _SafeStr_5832:Vector.<RewardTrackPointIndicatorView>;
      
      private var _freePagePrizes:Vector.<Vector.<RewardTrackPrize>>;
      
      private var _premiumPagePrizes:Vector.<Vector.<RewardTrackPrize>>;
      
      private var _pagePointValues:Vector.<Vector.<int>>;
      
      private var _SafeStr_4726:int;
      
      private var _disposed:Boolean;
      
      public function RewardTrackPrizeTrackView(param1:RewardTrackController, param2:RewardTrack, param3:_SafeCls_1828, param4:_SafeCls_1828, param5:_SafeCls_1828, param6:_SafeCls_1828, param7:_SafeCls_1828, param8:_SafeCls_1828, param9:IRegionWindow, param10:IRegionWindow, param11:_SafeCls_1828, param12:_SafeCls_1828)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4821 = param2;
         _content = param3;
         _SafeStr_8235 = param4;
         _SafeStr_7779 = param5;
         _SafeStr_7038 = param6;
         _SafeStr_7239 = param7;
         _SafeStr_7115 = param8;
         _SafeStr_6787 = param9;
         _SafeStr_6684 = param10;
         _SafeStr_7466 = param11;
         _SafeStr_7300 = param12;
         _layout = new RewardTrackPrizeLayout();
         _SafeStr_5984 = new RewardTrackMainProgressBarView(_SafeStr_7779);
         _SafeStr_7361 = new Vector.<RewardTrackPrizeView>();
         _SafeStr_7185 = new Vector.<RewardTrackPrizeView>();
         _SafeStr_6381 = new Vector.<RewardTrackPrizeView>();
         _SafeStr_5832 = new Vector.<RewardTrackPointIndicatorView>();
         _SafeStr_6787.addEventListener("WME_CLICK",onPreviousClicked);
         _SafeStr_6684.addEventListener("WME_CLICK",onNextClicked);
         refresh(false,true);
      }
      
      public function refresh(param1:Boolean, param2:Boolean) : void
      {
         _layout.rebuild(_SafeStr_4821,_content.width,_SafeStr_7038.width,15);
         buildPageData();
         ensurePrizeSlots(_SafeStr_7361,_SafeStr_7038,maxPrizeCount(_freePagePrizes));
         ensurePrizeSlots(_SafeStr_7185,_SafeStr_7239,maxPrizeCount(_premiumPagePrizes));
         ensurePointIndicatorSlots(maxPointIndicatorCount());
         if(param2)
         {
            _SafeStr_4726 = _layout.pageForPoints(_SafeStr_4821.points);
         }
         _SafeStr_4726 = Math.max(0,Math.min(_layout.pageCount - 1,_SafeStr_4726));
         refreshPage(param1);
      }
      
      public function pointsUpdated(param1:Boolean) : void
      {
         refreshPrizeStates();
         refreshPointIndicators();
         _SafeStr_5984.refreshByX(_layout.xForPoints(_SafeStr_4821.points,_SafeStr_4726),param1);
         refreshUnclaimedIndicators();
      }
      
      public function prizeClaimed(param1:RewardTrackPrize) : void
      {
         var _loc2_:RewardTrackPrizeView = getPrizeView(param1);
         if(_loc2_ != null)
         {
            _loc2_.refreshState();
         }
         else
         {
            refreshPrizeStates();
         }
         refreshUnclaimedIndicators();
      }
      
      public function premiumUpdated(param1:Boolean) : void
      {
         pointsUpdated(param1);
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_5984.update(param1);
      }
      
      private function buildPageData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:* = undefined;
         _freePagePrizes = createPrizePageData();
         _premiumPagePrizes = createPrizePageData();
         _pagePointValues = createPointPageData();
         var _loc3_:Vector.<Dictionary> = new Vector.<Dictionary>();
         _loc1_ = 0;
         while(_loc1_ < _layout.pageCount)
         {
            _loc3_.push(new Dictionary());
            _loc1_ += 1;
         }
         for each(var _loc4_ in _SafeStr_4821.prizes)
         {
            _loc1_ = _layout.pageForPoints(_loc4_.requiredPoints);
            _loc2_ = _loc4_.premium ? _premiumPagePrizes : _freePagePrizes;
            _loc2_[_loc1_].push(_loc4_);
            if(!_loc3_[_loc1_][_loc4_.requiredPoints])
            {
               _loc3_[_loc1_][_loc4_.requiredPoints] = true;
               _pagePointValues[_loc1_].push(_loc4_.requiredPoints);
            }
         }
      }
      
      private function createPrizePageData() : Vector.<Vector.<RewardTrackPrize>>
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<Vector.<RewardTrackPrize>> = new Vector.<Vector.<RewardTrackPrize>>();
         _loc2_ = 0;
         while(_loc2_ < _layout.pageCount)
         {
            _loc1_.push(new Vector.<RewardTrackPrize>());
            _loc2_ += 1;
         }
         return _loc1_;
      }
      
      private function createPointPageData() : Vector.<Vector.<int>>
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<Vector.<int>> = new Vector.<Vector.<int>>();
         _loc2_ = 0;
         while(_loc2_ < _layout.pageCount)
         {
            _loc1_.push(new Vector.<int>());
            _loc2_ += 1;
         }
         return _loc1_;
      }
      
      private function ensurePrizeSlots(param1:Vector.<RewardTrackPrizeView>, param2:_SafeCls_1828, param3:int) : void
      {
         var _loc4_:RewardTrackPrizeView = null;
         while(param1.length < param3)
         {
            _loc4_ = new RewardTrackPrizeView(param2);
            _loc4_.window.visible = false;
            _content.addChild(_loc4_.window);
            param1.push(_loc4_);
            _SafeStr_6381.push(_loc4_);
         }
      }
      
      private function ensurePointIndicatorSlots(param1:int) : void
      {
         var _loc2_:RewardTrackPointIndicatorView = null;
         while(_SafeStr_5832.length < param1)
         {
            _loc2_ = new RewardTrackPointIndicatorView(_SafeStr_7115);
            _loc2_.window.visible = false;
            _SafeStr_8235.addChild(_loc2_.window);
            _SafeStr_5832.push(_loc2_);
         }
      }
      
      private function refreshPage(param1:Boolean) : void
      {
         refreshPrizeSlots(_SafeStr_7361,_freePagePrizes[_SafeStr_4726]);
         refreshPrizeSlots(_SafeStr_7185,_premiumPagePrizes[_SafeStr_4726]);
         refreshPointIndicatorSlots(_pagePointValues[_SafeStr_4726]);
         _SafeStr_5984.refreshByX(_layout.xForPoints(_SafeStr_4821.points,_SafeStr_4726),param1);
         refreshNavigation();
      }
      
      private function refreshPrizeSlots(param1:Vector.<RewardTrackPrizeView>, param2:Vector.<RewardTrackPrize>) : void
      {
         var _loc4_:int = 0;
         var _loc5_:RewardTrackPrizeView = null;
         var _loc6_:RewardTrackPrize = null;
         var _loc3_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_];
            if(_loc4_ >= param2.length)
            {
               _loc5_.clear();
            }
            else
            {
               _loc6_ = param2[_loc4_];
               _loc5_.initialize(_SafeStr_4593,_SafeStr_4821,_loc6_);
               _loc3_ = _layout.xForPoints(_loc6_.requiredPoints,_SafeStr_4726);
               _loc5_.window.x = Math.round(_loc3_ - _loc5_.window.width / 2);
               _loc5_.window.visible = true;
            }
            _loc4_ += 1;
         }
      }
      
      private function refreshPointIndicatorSlots(param1:Vector.<int>) : void
      {
         var _loc4_:int = 0;
         var _loc2_:RewardTrackPointIndicatorView = null;
         var _loc3_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_5832.length)
         {
            _loc2_ = _SafeStr_5832[_loc4_];
            if(_loc4_ >= param1.length)
            {
               _loc2_.clear();
            }
            else
            {
               _loc2_.initialize(_SafeStr_4821,param1[_loc4_]);
               _loc3_ = _layout.xForPoints(param1[_loc4_],_SafeStr_4726);
               _loc2_.window.x = Math.round(_loc3_ - _loc2_.window.width / 2);
               _loc2_.window.visible = true;
            }
            _loc4_ += 1;
         }
      }
      
      private function maxPrizeCount(param1:Vector.<Vector.<RewardTrackPrize>>) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in param1)
         {
            _loc2_ = Math.max(_loc2_,_loc3_.length);
         }
         return _loc2_;
      }
      
      private function maxPointIndicatorCount() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _pagePointValues)
         {
            _loc1_ = Math.max(_loc1_,_loc2_.length);
         }
         return _loc1_;
      }
      
      private function refreshPrizeStates() : void
      {
         for each(var _loc1_ in _SafeStr_6381)
         {
            if(_loc1_.prize != null)
            {
               _loc1_.refreshState();
            }
         }
      }
      
      private function refreshPointIndicators() : void
      {
         for each(var _loc1_ in _SafeStr_5832)
         {
            _loc1_.refreshAvailability();
         }
      }
      
      private function getPrizeView(param1:RewardTrackPrize) : RewardTrackPrizeView
      {
         for each(var _loc2_ in _SafeStr_6381)
         {
            if(_loc2_.prize == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function refreshNavigation() : void
      {
         WindowUtils.disableSection(_SafeStr_6787,_SafeStr_4726 <= 0);
         WindowUtils.disableSection(_SafeStr_6684,_SafeStr_4726 >= _layout.pageCount - 1);
         refreshUnclaimedIndicators();
      }
      
      private function refreshUnclaimedIndicators() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(var _loc3_ in _SafeStr_4821.prizes)
         {
            if(!(!_loc3_.isClaimable(_SafeStr_4821) || isPrizeVisibleOnPage(_loc3_,_SafeStr_4726)))
            {
               if(_layout.pageForPoints(_loc3_.requiredPoints) < _SafeStr_4726)
               {
                  _loc1_ += 1;
               }
               else
               {
                  _loc2_ += 1;
               }
            }
         }
         setUnclaimedIndicator(_SafeStr_7466,previousUnclaimedCountText,_loc1_);
         setUnclaimedIndicator(_SafeStr_7300,nextUnclaimedCountText,_loc2_);
      }
      
      private function isPrizeVisibleOnPage(param1:RewardTrackPrize, param2:int) : Boolean
      {
         var _loc3_:Vector.<RewardTrackPrize> = param1.premium ? _premiumPagePrizes[param2] : _freePagePrizes[param2];
         return _loc3_.indexOf(param1) >= 0;
      }
      
      private function setUnclaimedIndicator(param1:_SafeCls_1828, param2:ITextWindow, param3:int) : void
      {
         param1.visible = param3 > 0;
         if(param3 > 0)
         {
            param2.text = String(param3);
         }
      }
      
      private function onPreviousClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4726 <= 0)
         {
            return;
         }
         _SafeStr_4726 -= 1;
         refreshPage(false);
      }
      
      private function onNextClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4726 >= _layout.pageCount - 1)
         {
            return;
         }
         _SafeStr_4726 += 1;
         refreshPage(false);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_6787.removeEventListener("WME_CLICK",onPreviousClicked);
         _SafeStr_6684.removeEventListener("WME_CLICK",onNextClicked);
         for each(var _loc2_ in _SafeStr_6381)
         {
            _loc2_.dispose();
         }
         for each(var _loc1_ in _SafeStr_5832)
         {
            _loc1_.dispose();
         }
         _SafeStr_5984.dispose();
         _SafeStr_7361 = null;
         _SafeStr_7185 = null;
         _SafeStr_6381 = null;
         _SafeStr_5832 = null;
         _freePagePrizes = null;
         _premiumPagePrizes = null;
         _pagePointValues = null;
         _SafeStr_5984 = null;
         _layout = null;
         _SafeStr_4593 = null;
         _SafeStr_4821 = null;
         _content = null;
         _SafeStr_8235 = null;
         _SafeStr_7779 = null;
         _SafeStr_7038 = null;
         _SafeStr_7239 = null;
         _SafeStr_7115 = null;
         _SafeStr_6787 = null;
         _SafeStr_6684 = null;
         _SafeStr_7466 = null;
         _SafeStr_7300 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get previousUnclaimedCountText() : ITextWindow
      {
         return _SafeStr_7466.findChildByName("previous_unclaimed_count") as ITextWindow;
      }
      
      private function get nextUnclaimedCountText() : ITextWindow
      {
         return _SafeStr_7300.findChildByName("next_unclaimed_count") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4726 = "_-Qy"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_5832 = "_-zA"
 * @identifier _SafeStr_5984 = "_-TF"
 * @identifier _SafeStr_6381 = "_-W2v"
 * @identifier _SafeStr_6684 = "_-2d"
 * @identifier _SafeStr_6787 = "_-P1H"
 * @identifier _SafeStr_7038 = "_-Y1o"
 * @identifier _SafeStr_7115 = "_-cu"
 * @identifier _SafeStr_7185 = "_-mQ"
 * @identifier _SafeStr_7239 = "_-Pv"
 * @identifier _SafeStr_7300 = "_-w1g"
 * @identifier _SafeStr_7361 = "_-62H"
 * @identifier _SafeStr_7466 = "_-51"
 * @identifier _SafeStr_7779 = "_-A2u"
 * @identifier _SafeStr_8235 = "_-mK"
 */
