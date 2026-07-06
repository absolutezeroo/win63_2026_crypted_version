package com.sulake.habbo.quest.rewardtrack.view
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackPrize;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   import com.sulake.habbo.quest.rewardtrack.view.header.RewardTrackHeaderView;
   import com.sulake.habbo.quest.rewardtrack.view.prizes.RewardTrackPrizeTrackView;
   import com.sulake.habbo.quest.rewardtrack.view.tasks.RewardTrackTaskDetailsView;
   import com.sulake.habbo.quest.rewardtrack.view.tasks.RewardTrackTaskListView;
   import com.sulake.habbo.quest.rewardtrack.view.theme.RewardTrackTheme;
   import flash.geom.Point;
   
   public class RewardTrackView implements _SafeCls_47, _SafeCls_64
   {
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_7038:_SafeCls_1828;
      
      private var _SafeStr_7239:_SafeCls_1828;
      
      private var _SafeStr_7115:_SafeCls_1828;
      
      private var _SafeStr_6979:_SafeCls_1828;
      
      private var _SafeStr_5521:_SafeCls_1828;
      
      private var _theme:RewardTrackTheme;
      
      private var _headerView:RewardTrackHeaderView;
      
      private var _SafeStr_5815:RewardTrackPrizeTrackView;
      
      private var _SafeStr_6035:RewardTrackTaskListView;
      
      private var _SafeStr_6581:RewardTrackTaskDetailsView;
      
      private var _disposed:Boolean;
      
      public function RewardTrackView(param1:RewardTrackController, param2:RewardTrack)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4821 = param2;
         _theme = RewardTrackTheme.resolve(_SafeStr_4821.theme);
         _window = _SafeStr_4593.windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("reward_track_main_xml").content),1) as _SafeCls_2110;
         _theme.applyTo(_window);
         extractTemplates();
         _window.enableLookupCache();
         closeButton.addEventListener("WME_CLICK",onCloseClicked);
      }
      
      public function initialize() : void
      {
         _headerView = new RewardTrackHeaderView(_SafeStr_4593,headerContainer,_SafeStr_4821);
         _SafeStr_6581 = new RewardTrackTaskDetailsView(_SafeStr_4593,taskInfoContainer,_SafeStr_5521,_theme);
         _SafeStr_6035 = new RewardTrackTaskListView(_SafeStr_4593,taskListContainer,_SafeStr_6979,_SafeStr_6581,_SafeStr_4821,_theme);
         _SafeStr_5815 = new RewardTrackPrizeTrackView(_SafeStr_4593,_SafeStr_4821,prizeContent,pointsIndicator,mainLoadingBar,_SafeStr_7038,_SafeStr_7239,_SafeStr_7115,previousButton,nextButton,previousUnclaimedIndicator,nextUnclaimedIndicator);
      }
      
      private function extractTemplates() : void
      {
         _SafeStr_7038 = prizeContent.removeChild(prizeContent.findChildByName("prize_template")) as _SafeCls_1828;
         _SafeStr_7239 = prizeContent.removeChild(prizeContent.findChildByName("prize_template_premium")) as _SafeCls_1828;
         _SafeStr_7115 = pointsIndicator.removeChild(pointsIndicator.findChildByName("point_indicator_template")) as _SafeCls_1828;
         _SafeStr_6979 = tasksList.removeListItemAt(0) as _SafeCls_1828;
         _SafeStr_5521 = levelsList.removeListItemAt(0) as _SafeCls_1828;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         _headerView.refreshOwnAvatar();
         if(_window.parent == null)
         {
            _loc1_ = _SafeStr_4593.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_window.parent != null)
         {
            _loc1_ = _SafeStr_4593.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function activate() : void
      {
         _window.activate();
      }
      
      public function center() : void
      {
         _window.center();
      }
      
      public function isShowing() : Boolean
      {
         return _window.parent != null;
      }
      
      public function get shouldAnimate() : Boolean
      {
         return isShowing();
      }
      
      public function taskProgressUpdated(param1:RewardTrackTask, param2:Boolean, param3:Boolean) : void
      {
         _headerView.refreshPoints();
         _SafeStr_5815.pointsUpdated(shouldAnimate);
         if(param1 != null)
         {
            _SafeStr_6035.taskProgressUpdated(param1,param2,param3,shouldAnimate);
         }
      }
      
      public function prizeClaimed(param1:RewardTrackPrize) : void
      {
         _headerView.refreshRewardsCollected();
         _SafeStr_5815.prizeClaimed(param1);
      }
      
      public function premiumPurchased() : void
      {
         _headerView.refreshPoints();
         _SafeStr_6035.premiumUpdated();
         _SafeStr_5815.premiumUpdated(shouldAnimate);
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_6035.update(param1);
         _SafeStr_5815.update(param1);
      }
      
      public function get location() : Point
      {
         return new Point(_window.x,_window.y);
      }
      
      public function setLocation(param1:Point) : void
      {
         _window.x = param1.x;
         _window.y = param1.y;
      }
      
      private function onCloseClicked(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5815 != null)
         {
            _SafeStr_5815.dispose();
         }
         if(_SafeStr_6035 != null)
         {
            _SafeStr_6035.dispose();
         }
         if(_SafeStr_6581 != null)
         {
            _SafeStr_6581.dispose();
         }
         if(_headerView != null)
         {
            _headerView.dispose();
         }
         closeButton.removeEventListener("WME_CLICK",onCloseClicked);
         hide();
         _SafeStr_7038.dispose();
         _SafeStr_7239.dispose();
         _SafeStr_7115.dispose();
         _SafeStr_6979.dispose();
         _SafeStr_5521.dispose();
         _window.dispose();
         _SafeStr_5815 = null;
         _SafeStr_6035 = null;
         _SafeStr_6581 = null;
         _headerView = null;
         _SafeStr_7038 = null;
         _SafeStr_7239 = null;
         _SafeStr_7115 = null;
         _SafeStr_6979 = null;
         _SafeStr_5521 = null;
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_4821 = null;
         _theme = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get track() : RewardTrack
      {
         return _SafeStr_4821;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get headerContainer() : _SafeCls_1828
      {
         return _window.findChildByName("header") as _SafeCls_1828;
      }
      
      private function get prizeContent() : _SafeCls_1828
      {
         return _window.findChildByName("prize_content") as _SafeCls_1828;
      }
      
      private function get pointsIndicator() : _SafeCls_1828
      {
         return _window.findChildByName("points_indicator") as _SafeCls_1828;
      }
      
      private function get trackContainer() : _SafeCls_1828
      {
         return _window.findChildByName("track") as _SafeCls_1828;
      }
      
      private function get mainLoadingBar() : _SafeCls_1828
      {
         return trackContainer.findChildByName("loading_bar") as _SafeCls_1828;
      }
      
      private function get previousButton() : IRegionWindow
      {
         return _window.findChildByName("previous_btn") as IRegionWindow;
      }
      
      private function get nextButton() : IRegionWindow
      {
         return _window.findChildByName("next_btn") as IRegionWindow;
      }
      
      private function get previousUnclaimedIndicator() : _SafeCls_1828
      {
         return _window.findChildByName("previous_unclaimed_indicator") as _SafeCls_1828;
      }
      
      private function get nextUnclaimedIndicator() : _SafeCls_1828
      {
         return _window.findChildByName("next_unclaimed_indicator") as _SafeCls_1828;
      }
      
      private function get taskListContainer() : _SafeCls_1828
      {
         return _window.findChildByName("task_list") as _SafeCls_1828;
      }
      
      private function get taskInfoContainer() : _SafeCls_1828
      {
         return _window.findChildByName("task_info") as _SafeCls_1828;
      }
      
      private function get tasksList() : IScrollableListWindow
      {
         return _window.findChildByName("tasks") as IScrollableListWindow;
      }
      
      private function get levelsList() : IScrollableListWindow
      {
         return _window.findChildByName("levels") as IScrollableListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_5521 = "_-r1J"
 * @identifier _SafeStr_5815 = "_-P1Q"
 * @identifier _SafeStr_6035 = "_-E1S"
 * @identifier _SafeStr_6581 = "_-T1m"
 * @identifier _SafeStr_6979 = "_-B"
 * @identifier _SafeStr_7038 = "_-Y1o"
 * @identifier _SafeStr_7115 = "_-cu"
 * @identifier _SafeStr_7239 = "_-Pv"
 */
