package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_4040._SafeCls_4320;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class LeaderboardViewController implements _SafeCls_47, _SafeCls_67
   {
      
      private static const STATE_FRIENDS_ALLTIME:int = 0;
      
      private static const STATE_ALLTIME:int = 1;
      
      private static const STATE_WEEKLY:int = 2;
      
      private static const STATE_FRIENDS_WEEKLY:int = 3;
      
      private static const STATE_GROUP_WEEKLY:int = 4;
      
      private static const STATE_GROUP_ALLTIME:int = 5;
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _localization:_SafeCls_85;
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _listBorder:_SafeCls_1728;
      
      private var _SafeStr_8025:ITextLinkWindow;
      
      private var _SafeStr_8313:ITextLinkWindow;
      
      private var _SafeStr_7770:ITextLinkWindow;
      
      private var _SafeStr_7102:_SafeCls_2133;
      
      private var _SafeStr_6193:ITextWindow;
      
      private var _SafeStr_7336:_SafeCls_2133;
      
      private var _SafeStr_6942:ITextWindow;
      
      private var _SafeStr_5933:IRegionWindow;
      
      private var _SafeStr_6693:IRegionWindow;
      
      private var _nextWeek:IRegionWindow;
      
      private var _previousWeek:IRegionWindow;
      
      private var _SafeStr_6121:String;
      
      private var _SafeStr_4956:int;
      
      private var _SafeStr_5870:Timer;
      
      private var _avatarPlaceholders:_SafeCls_481;
      
      private var _SafeStr_5432:LeaderboardTable;
      
      private var _SafeStr_5796:TotalLeaderboardTable;
      
      private var _SafeStr_5583:TotalGroupLeaderboardTable;
      
      private var _SafeStr_4897:WeeklyTotalLeaderboardTable;
      
      private var _SafeStr_4856:WeeklyGroupLeaderboardTable;
      
      private var _SafeStr_4884:WeeklyFriendLeaderboardTable;
      
      private var _SafeStr_9756:Boolean;
      
      private var _selectedGame:int = 0;
      
      public function LeaderboardViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4581 = param1;
         _localization = param1.localization;
         _avatarPlaceholders = new _SafeCls_481();
         _SafeStr_9756 = _SafeStr_4581.config.getBoolean("games.highscores.scrolling.enabled");
         _SafeStr_5432 = new LeaderboardTable(_SafeStr_4581);
         _SafeStr_5796 = new TotalLeaderboardTable(_SafeStr_4581);
         _SafeStr_5583 = new TotalGroupLeaderboardTable(_SafeStr_4581);
         _SafeStr_4897 = new WeeklyTotalLeaderboardTable(_SafeStr_4581);
         _SafeStr_4856 = new WeeklyGroupLeaderboardTable(_SafeStr_4581);
         _SafeStr_4884 = new WeeklyFriendLeaderboardTable(_SafeStr_4581);
         sendGetFriendsAllTimeData();
      }
      
      public function set selectedGame(param1:int) : void
      {
         _selectedGame = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_4581 = null;
         _SafeStr_4652 = null;
         _listBorder = null;
         _SafeStr_8025 = null;
         _SafeStr_8313 = null;
         _SafeStr_7770 = null;
         _SafeStr_7102 = null;
         _SafeStr_6193 = null;
         _SafeStr_7336 = null;
         _SafeStr_6942 = null;
         _SafeStr_5933 = null;
         _SafeStr_6693 = null;
         _nextWeek = null;
         _previousWeek = null;
         _SafeStr_6121 = null;
         _avatarPlaceholders.dispose();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5432)
         {
            _SafeStr_5432.dispose();
            _SafeStr_5432 = null;
         }
         if(_SafeStr_5796)
         {
            _SafeStr_5796.dispose();
            _SafeStr_5796 = null;
         }
         if(_SafeStr_5583)
         {
            _SafeStr_5583.dispose();
            _SafeStr_5583 = null;
         }
         if(_SafeStr_4897)
         {
            _SafeStr_4897.dispose();
            _SafeStr_4897 = null;
         }
         if(_SafeStr_4856)
         {
            _SafeStr_4856.dispose();
            _SafeStr_4856 = null;
         }
         if(_SafeStr_4884)
         {
            _SafeStr_4884.dispose();
            _SafeStr_4884 = null;
         }
         disposeWeeklyResetTimer();
         _disposed = true;
      }
      
      private function disposeWeeklyResetTimer() : void
      {
         if(_SafeStr_5870 != null)
         {
            _SafeStr_5870.removeEventListener("timer",onTick);
            _SafeStr_5870.stop();
            _SafeStr_5870 = null;
         }
      }
      
      private function startWeeklyResetTimer(param1:int) : void
      {
         _SafeStr_5870 = new Timer(60000,param1);
         _SafeStr_5870.addEventListener("timer",onTick);
         _SafeStr_5870.start();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function enableAllTimeButton() : void
      {
         _SafeStr_6193.textColor = 0;
         _SafeStr_6942.textColor = 16777215;
         WindowUtils.setElementImage(_SafeStr_7102,getBitmap("left_blue"));
         WindowUtils.setElementImage(_SafeStr_7336,getBitmap("right_black"));
      }
      
      private function enableThisWeekButton() : void
      {
         _SafeStr_6193.textColor = 16777215;
         _SafeStr_6942.textColor = 0;
         WindowUtils.setElementImage(_SafeStr_7102,getBitmap("left_black"));
         WindowUtils.setElementImage(_SafeStr_7336,getBitmap("right_blue"));
      }
      
      public function showFriendsAllTime() : void
      {
         _SafeStr_4597 = 0;
         sendGetFriendsAllTimeData();
         visible = true;
         _window.caption = "${snowwar.leaderboard.friends}";
         enableAllTimeButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showAllTime() : void
      {
         _SafeStr_4597 = 1;
         sendGetAllTimeData();
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableAllTimeButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showGroupAllTime() : void
      {
         _SafeStr_4597 = 5;
         sendGetAllTimeGroupData();
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableAllTimeButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showWeekly() : void
      {
         _SafeStr_4597 = 2;
         _SafeStr_4897.offset = 0;
         sendGetWeeklyData(0);
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableThisWeekButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showGroupWeekly() : void
      {
         _SafeStr_4597 = 4;
         _SafeStr_4856.offset = 0;
         sendGetGroupWeeklyData(0);
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableThisWeekButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showFriendsWeekly() : void
      {
         _SafeStr_4597 = 3;
         _SafeStr_4884.offset = 0;
         sendGetFriendsWeeklyData(0);
         visible = true;
         _window.caption = "${snowwar.leaderboard.friends}";
         enableThisWeekButton();
         updateWeekSelection();
         populateList();
      }
      
      public function addAllTimeData(param1:Array, param2:int) : void
      {
         _SafeStr_5796.addEntries(param1,param2);
         if(_SafeStr_4597 == 1 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addAllTimeGroupData(param1:Array, param2:int, param3:int) : void
      {
         _SafeStr_5583.addGroupEntries(param1,param2,param3);
         if(_SafeStr_4597 == 5 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addWeeklyData(param1:int, param2:int, param3:Array, param4:int, param5:int, param6:int) : void
      {
         disposeWeeklyResetTimer();
         _SafeStr_4956 = param6;
         _SafeStr_6121 = param1 + "/" + param2;
         _SafeStr_4897.maxOffset = param5;
         _SafeStr_4897.addEntries(param3,param4);
         if(_SafeStr_4597 == 2 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addWeeklyGroupData(param1:int, param2:int, param3:Array, param4:int, param5:int, param6:int, param7:int) : void
      {
         disposeWeeklyResetTimer();
         _SafeStr_4956 = param6;
         _SafeStr_6121 = param1 + "/" + param2;
         _SafeStr_4856.maxOffset = param5;
         _SafeStr_4856.addGroupEntries(param3,param4,param7);
         if(_SafeStr_4597 == 4 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addFriendAllTimeData(param1:Array, param2:int) : void
      {
         _SafeStr_5432.addEntries(param1,param2);
         if(_SafeStr_4597 == 0 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addFriendWeeklyData(param1:int, param2:int, param3:Array, param4:int, param5:int, param6:int) : void
      {
         disposeWeeklyResetTimer();
         _SafeStr_4956 = param6;
         _SafeStr_6121 = param1 + "/" + param2;
         _SafeStr_4884.maxOffset = param5;
         _SafeStr_4884.addEntries(param3,param4);
         if(_SafeStr_4597 == 3 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function hide() : void
      {
         visible = false;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_2133 = _avatarPlaceholders.remove(param1);
         if(_loc2_ && !_loc2_.disposed)
         {
            setAvatarImage(_loc2_,param1);
         }
      }
      
      private function sendGetFriendsAllTimeData() : void
      {
         _SafeStr_5432.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetAllTimeData() : void
      {
         _SafeStr_5796.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetAllTimeGroupData() : void
      {
         _SafeStr_5583.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetWeeklyData(param1:int) : void
      {
         _SafeStr_4897.offset = param1;
         _SafeStr_4897.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetGroupWeeklyData(param1:int) : void
      {
         _SafeStr_4856.offset = param1;
         _SafeStr_4856.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetFriendsWeeklyData(param1:int) : void
      {
         _SafeStr_4884.offset = param1;
         _SafeStr_4884.revertToDefaultView(_selectedGame);
      }
      
      private function get visible() : Boolean
      {
         return _window && _window.visible;
      }
      
      private function set visible(param1:Boolean) : void
      {
         if(param1 && !_window)
         {
            createMainWindow();
         }
         if(param1)
         {
            _window.visible = true;
            _window.activate();
         }
         else if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function createMainWindow() : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc1_:_SafeCls_1728 = null;
         if(!_window)
         {
            _window = WindowUtils.createWindow("snowwar_leaderboard",1) as _SafeCls_1828;
            _window.center();
            _window.findChildByTag("close").addEventListener("WME_CLICK",onClose);
            _SafeStr_4652 = _window.findChildByName("list") as IItemListWindow;
            _listBorder = _window.findChildByName("listBorder");
            _SafeStr_8025 = _window.findChildByName("changeView") as ITextLinkWindow;
            _SafeStr_8025.addEventListener("WME_CLICK",onChangeView);
            _SafeStr_8313 = _window.findChildByName("changeGroupView") as ITextLinkWindow;
            _SafeStr_8313.addEventListener("WME_CLICK",onChangeGroupView);
            _SafeStr_7770 = _window.findChildByName("changeFriendsView") as ITextLinkWindow;
            _SafeStr_7770.addEventListener("WME_CLICK",onChangeFriendsView);
            _loc2_ = _window.findChildByName("all_time_region");
            _loc2_.addEventListener("WME_DOWN",onAllTimeButtonDown);
            _loc1_ = _window.findChildByName("this_week_region");
            _loc1_.addEventListener("WME_DOWN",onThisWeekButtonDown);
            _SafeStr_7336 = _window.findChildByName("all_time_image") as _SafeCls_2133;
            _SafeStr_7102 = _window.findChildByName("this_week_image") as _SafeCls_2133;
            _SafeStr_6942 = _window.findChildByName("all_time_text") as ITextWindow;
            _SafeStr_6193 = _window.findChildByName("this_week_text") as ITextWindow;
            _SafeStr_5933 = _window.findChildByName("scrollUp") as IRegionWindow;
            addScrollButtonEventListeners(_SafeStr_5933);
            WindowUtils.setElementImage(_SafeStr_5933.getChildAt(0),getBitmap("scroll_up_normal"));
            _SafeStr_6693 = _window.findChildByName("scrollDown") as IRegionWindow;
            addScrollButtonEventListeners(_SafeStr_6693);
            WindowUtils.setElementImage(_SafeStr_6693.getChildAt(0),getBitmap("scroll_down_normal"));
            _nextWeek = _window.findChildByName("nextWeek") as IRegionWindow;
            _nextWeek.addEventListener("WME_CLICK",onNextWeekButton);
            _nextWeek.visible = false;
            _previousWeek = _window.findChildByName("previousWeek") as IRegionWindow;
            _previousWeek.addEventListener("WME_CLICK",onPreviousWeekButton);
            _previousWeek.visible = false;
            updateScrollButtons();
            updateWeekSelection();
         }
      }
      
      private function addScrollButtonEventListeners(param1:_SafeCls_1728) : void
      {
         param1.addEventListener("WME_CLICK",onScrollButton);
         param1.addEventListener("WME_OVER",onScrollButton);
         param1.addEventListener("WME_OUT",onScrollButton);
         param1.addEventListener("WME_DOWN",onScrollButton);
         param1.addEventListener("WME_UP",onScrollButton);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function onChangeView(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_4597 - 1)
         {
            case 0:
               showAllTime();
               break;
            case 1:
               showWeekly();
               break;
            default:
               _SafeStr_4597 = 2;
               showWeekly();
         }
      }
      
      private function onChangeFriendsView(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_4597)
         {
            case 0:
               showFriendsAllTime();
               break;
            case 3:
               showFriendsWeekly();
               break;
            default:
               _SafeStr_4597 = 3;
               showFriendsWeekly();
         }
      }
      
      private function onChangeGroupView(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_4597 - 4)
         {
            case 0:
               showGroupWeekly();
               break;
            case 1:
               showGroupAllTime();
               break;
            default:
               _SafeStr_4597 = 4;
               showGroupWeekly();
         }
      }
      
      private function onAllTimeButtonDown(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_4597 - 2)
         {
            case 0:
               showAllTime();
               break;
            case 1:
               showFriendsAllTime();
               break;
            case 2:
               showGroupAllTime();
         }
      }
      
      private function onThisWeekButtonDown(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_4597)
         {
            case 0:
               showFriendsWeekly();
               break;
            case 1:
               showWeekly();
               break;
            case 5:
               showGroupWeekly();
         }
      }
      
      private function getCurrentLeaderboard() : LeaderboardTable
      {
         var _loc1_:LeaderboardTable = null;
         switch(_SafeStr_4597)
         {
            case 0:
               _loc1_ = _SafeStr_5432;
               break;
            case 1:
               _loc1_ = _SafeStr_5796;
               break;
            case 2:
               _loc1_ = _SafeStr_4897;
               break;
            case 3:
               _loc1_ = _SafeStr_4884;
               break;
            case 4:
               _loc1_ = _SafeStr_4856;
               break;
            case 5:
               _loc1_ = _SafeStr_5583;
               break;
            default:
               HabboGamesCom.log("Invalid state " + _SafeStr_4597);
         }
         return _loc1_;
      }
      
      private function onScrollUp() : void
      {
         var _loc1_:LeaderboardTable = getCurrentLeaderboard();
         if(_loc1_ && _loc1_.scrollUp())
         {
            populateList();
         }
      }
      
      private function onScrollDown() : void
      {
         var _loc1_:LeaderboardTable = getCurrentLeaderboard();
         if(_loc1_ && _loc1_.scrollDown())
         {
            populateList();
         }
      }
      
      private function onScrollButton(param1:WindowMouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = param1.window == _SafeStr_5933 ? "up" : "down";
         switch(param1.type)
         {
            case "WME_CLICK":
               param1.window == _SafeStr_5933 ? onScrollUp() : onScrollDown();
               return;
            case "WME_OUT":
               _loc4_ = "normal";
               break;
            case "WME_OVER":
               _loc4_ = "hilite";
               break;
            case "WME_DOWN":
               _loc4_ = "click";
               break;
            case "WME_UP":
               _loc4_ = "normal";
         }
         var _loc3_:String = "scroll_" + _loc5_ + "_" + _loc4_;
         var _loc2_:_SafeCls_1828 = param1.window as _SafeCls_1828;
         WindowUtils.setElementImage(_loc2_.getChildAt(0),getBitmap(_loc3_));
      }
      
      private function onNextWeekButton(param1:WindowMouseEvent) : void
      {
         if(_nextWeek.visible)
         {
            switch(_SafeStr_4597 - 2)
            {
               case 0:
                  sendGetWeeklyData(_SafeStr_4897.offset - 1);
                  break;
               case 1:
                  sendGetFriendsWeeklyData(_SafeStr_4884.offset - 1);
                  break;
               case 2:
                  sendGetGroupWeeklyData(_SafeStr_4856.offset - 1);
            }
         }
      }
      
      private function onPreviousWeekButton(param1:WindowMouseEvent) : void
      {
         if(_previousWeek.visible)
         {
            switch(_SafeStr_4597 - 2)
            {
               case 0:
                  sendGetWeeklyData(_SafeStr_4897.offset + 1);
                  break;
               case 1:
                  sendGetFriendsWeeklyData(_SafeStr_4884.offset + 1);
                  break;
               case 2:
                  sendGetGroupWeeklyData(_SafeStr_4856 + 1);
            }
         }
      }
      
      private function updateWeekSelection() : void
      {
         switch(_SafeStr_4597 - 2)
         {
            case 0:
               _nextWeek.visible = _SafeStr_4897.offset > 0;
               _previousWeek.visible = _SafeStr_4897.offset < _SafeStr_4897.maxOffset;
               break;
            case 1:
               _nextWeek.visible = _SafeStr_4884.offset > 0;
               _previousWeek.visible = _SafeStr_4884.offset < _SafeStr_4884.maxOffset;
               break;
            case 2:
               _nextWeek.visible = _SafeStr_4856.offset > 0;
               _previousWeek.visible = _SafeStr_4856.offset < _SafeStr_4856.maxOffset;
               break;
            default:
               _nextWeek.visible = false;
               _previousWeek.visible = false;
         }
         if(_nextWeek.visible)
         {
            _SafeStr_6193.caption = _SafeStr_6121;
         }
         else
         {
            _SafeStr_6193.caption = "${snowwar.leaderboard.this_week}";
         }
         switch(_SafeStr_4597 - 2)
         {
            case 0:
            case 1:
            case 2:
               if(!_nextWeek.visible)
               {
                  showTimeUntilWeeklyReset();
                  if(_SafeStr_5870 == null)
                  {
                     startWeeklyResetTimer(_SafeStr_4956);
                  }
                  break;
               }
            default:
               WindowUtils.hideElement(_window,"reset_text");
               disposeWeeklyResetTimer();
         }
      }
      
      private function showTimeUntilWeeklyReset() : void
      {
         WindowUtils.showElement(_window,"reset_text");
         var _loc3_:int = convertToDays(_SafeStr_4956);
         var _loc1_:int = convertToHours(_SafeStr_4956);
         var _loc2_:int = convertToMinutes(_SafeStr_4956);
         _localization.registerParameter("snowwar.leaderboard.weekly_reset","days","" + convertToDays(_SafeStr_4956));
         _localization.registerParameter("snowwar.leaderboard.weekly_reset","hours","" + convertToHours(_SafeStr_4956));
         _localization.registerParameter("snowwar.leaderboard.weekly_reset","minutes","" + convertToMinutes(_SafeStr_4956));
         WindowUtils.setCaption(_window.findChildByName("reset_text"),"${" + "snowwar.leaderboard.weekly_reset" + "}");
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(!_nextWeek.visible && (_SafeStr_4597 == 2 || _SafeStr_4597 == 3))
         {
            if(_SafeStr_4956 > 0)
            {
               _SafeStr_4956 = _SafeStr_4956 - 1;
            }
            showTimeUntilWeeklyReset();
         }
      }
      
      private function convertToDays(param1:int) : int
      {
         return Math.floor(param1 / 60 / 24);
      }
      
      private function convertToHours(param1:int) : int
      {
         var _loc2_:int = convertToDays(param1);
         return Math.floor((param1 - _loc2_ * 24 * 60) / 60);
      }
      
      private function convertToMinutes(param1:int) : int
      {
         var _loc3_:int = convertToDays(param1);
         var _loc2_:int = convertToHours(param1);
         return param1 - _loc3_ * 24 * 60 - _loc2_ * 60;
      }
      
      private function getData() : Array
      {
         switch(_SafeStr_4597)
         {
            case 0:
               return _SafeStr_5432.getVisibleEntries();
            case 1:
               return _SafeStr_5796.getVisibleEntries();
            case 2:
               return _SafeStr_4897.getVisibleEntries();
            case 3:
               return _SafeStr_4884.getVisibleEntries();
            case 4:
               return _SafeStr_4856.getVisibleEntries();
            case 5:
               return _SafeStr_5583.getVisibleEntries();
            default:
               return null;
         }
      }
      
      private function getFavouriteGroupId() : int
      {
         switch(_SafeStr_4597 - 4)
         {
            case 0:
               return _SafeStr_4856.favouriteGroupId;
            case 1:
               return _SafeStr_5583.favouriteGroupId;
            default:
               return -1;
         }
      }
      
      private function populateList() : void
      {
         var _loc8_:_SafeCls_4320 = null;
         var _loc15_:_SafeCls_1828 = null;
         var _loc11_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc2_:_SafeCls_1828 = null;
         var _loc6_:_SafeCls_1728 = null;
         var _loc7_:int = 0;
         var _loc14_:_SafeCls_1828 = null;
         var _loc3_:_SafeCls_1828 = null;
         var _loc4_:Array = getData();
         var _loc10_:int = getFavouriteGroupId();
         var _loc9_:int = _SafeStr_4581.sessionDataManager.userId;
         if(!_loc4_ || _loc4_.length == 0)
         {
            _SafeStr_4652.visible = false;
            _listBorder.visible = false;
            return;
         }
         var _loc5_:int = 0;
         _SafeStr_4652.destroyListItems();
         var _loc12_:_SafeCls_1828 = WindowUtils.createWindow("snowwar_leaderboard_entry") as _SafeCls_1828;
         while(_loc5_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc5_];
            if(_loc8_)
            {
               _loc15_ = _loc12_.clone() as _SafeCls_1828;
               _loc15_.findChildByName("rank").caption = _loc8_.rank.toString();
               _loc15_.findChildByName("score").caption = _loc8_.score.toString();
               _loc15_.findChildByName("name").caption = _loc8_.name;
               _loc11_ = _loc8_.gender == "g";
               if(_loc11_)
               {
                  setGroupBadgeImage(_loc15_.findChildByName("avatarImage") as _SafeCls_2133,_loc8_.figure);
               }
               else
               {
                  setAvatarImage(_loc15_.findChildByName("avatarImage") as _SafeCls_2133,_loc8_.figure,_loc8_.gender);
               }
               _loc13_ = _SafeStr_4597 == 1 || _SafeStr_4597 == 5;
               _loc1_ = _loc13_ && (_loc8_.userId == _loc9_ || _loc11_ && _loc8_.userId == _loc10_);
               if(!_loc11_ && _loc8_.userId != _SafeStr_4581.sessionDataManager.userId || _loc11_ && _loc8_.userId != _loc10_ || _loc1_ && _loc5_ < _loc4_.length - 1)
               {
                  _loc15_.findChildByName("highlight").visible = false;
                  _loc15_.findChildByName("divider").visible = false;
                  _loc2_ = _SafeStr_4652.getListItemAt(_SafeStr_4652.numListItems - 1) as _SafeCls_1828;
                  if(_loc2_)
                  {
                     _loc2_.findChildByName("divider").visible = false;
                  }
               }
               _loc15_.findChildByName("imageRegion").id = _loc8_.userId;
               if(_loc8_.gender == "g")
               {
                  _loc15_.findChildByName("imageRegion").addEventListener("WME_CLICK",onGroupImageRegion);
               }
               else
               {
                  _loc15_.findChildByName("imageRegion").addEventListener("WME_CLICK",onImageRegion);
               }
               _SafeStr_4652.addListItem(_loc15_);
            }
            _loc5_++;
         }
         if(_SafeStr_4597 == 1 || _SafeStr_4597 == 5 || _SafeStr_4597 == 2 || _SafeStr_4597 == 4)
         {
            if(_loc5_ % _SafeStr_5432.viewSize != 0)
            {
               _loc6_ = _SafeStr_4652.getListItemAt(_SafeStr_4652.numListItems - 1);
               _loc7_ = 0;
               while(_loc7_ < _loc5_ % _SafeStr_5432.viewSize - 1)
               {
                  _loc14_ = _loc12_.clone() as _SafeCls_1828;
                  _loc14_.findChildByName("rank").caption = "";
                  _loc14_.findChildByName("score").caption = "";
                  _loc14_.findChildByName("name").caption = "";
                  _loc14_.findChildByName("highlight").visible = false;
                  _loc14_.findChildByName("divider").visible = false;
                  _loc3_ = _SafeStr_4652.getListItemAt(_SafeStr_4652.numListItems - 1) as _SafeCls_1828;
                  if(_loc3_)
                  {
                     _loc3_.findChildByName("divider").visible = false;
                  }
                  _loc14_.removeChild(_loc14_.findChildByName("imageRegion"));
                  _SafeStr_4652.addListItem(_loc14_);
                  _loc7_++;
               }
               _SafeStr_4652.addListItem(_loc6_);
            }
         }
         _loc12_.dispose();
         _loc12_ = _SafeStr_4652.getListItemAt(_SafeStr_4652.numListItems - 1) as _SafeCls_1828;
         if(_loc12_)
         {
            _loc12_.findChildByName("divider").visible = false;
         }
         _SafeStr_4652.visible = true;
         _listBorder.visible = true;
         updateScrollButtons();
         _window.invalidate();
      }
      
      private function setGroupBadgeImage(param1:_SafeCls_2133, param2:String) : *
      {
         var _loc3_:BitmapData = _SafeStr_4581.sessionDataManager.getGroupBadgeImage(param2);
         if(_loc3_)
         {
            _avatarPlaceholders.remove(param2);
            _avatarPlaceholders.add(param2,param1);
            WindowUtils.setElementImage(param1,_loc3_);
            _loc3_.dispose();
         }
      }
      
      private function setAvatarImage(param1:_SafeCls_2133, param2:String, param3:String = null) : void
      {
         var _loc4_:BitmapData = null;
         var _loc5_:_SafeCls_1793 = _SafeStr_4581.avatarManager.createAvatarImage(param2,"h",param3,this);
         if(_loc5_)
         {
            _loc5_.setDirection("full",2);
            _loc4_ = _loc5_.getCroppedImage("head");
            if(_loc5_.isPlaceholder())
            {
               _avatarPlaceholders.remove(param2);
               _avatarPlaceholders.add(param2,param1);
            }
            _loc5_.dispose();
         }
         WindowUtils.setElementImage(param1,_loc4_);
         _loc4_.dispose();
      }
      
      private function onImageRegion(param1:WindowMouseEvent) : void
      {
         _SafeStr_4581.groupsManager.showExtendedProfile(param1.window.id);
      }
      
      private function onGroupImageRegion(param1:WindowMouseEvent) : void
      {
         _SafeStr_4581.groupsManager.showGroupBadgeInfo(false,param1.window.id);
      }
      
      private function updateScrollButtons() : void
      {
         var _loc1_:LeaderboardTable = getCurrentLeaderboard();
         if(_loc1_ && _SafeStr_9756)
         {
            _SafeStr_5933.visible = _loc1_.canScrollUp();
            _SafeStr_6693.visible = _loc1_.canScrollDown();
         }
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         var _loc2_:_SafeCls_1742 = _SafeStr_4581.assets.getAssetByName(param1);
         if(_loc2_)
         {
            return _loc2_.content as BitmapData;
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_4320 = "_-t1I"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4856 = "_-T2q"
 * @identifier _SafeStr_4884 = "_-Q2I"
 * @identifier _SafeStr_4897 = "_-kY"
 * @identifier _SafeStr_4956 = "_-us"
 * @identifier _SafeStr_5432 = "_-R1s"
 * @identifier _SafeStr_5583 = "_-6c"
 * @identifier _SafeStr_5796 = "_-jC"
 * @identifier _SafeStr_5870 = "_-w1"
 * @identifier _SafeStr_5933 = "_-hp"
 * @identifier _SafeStr_6121 = "_-R1c"
 * @identifier _SafeStr_6193 = "_-6l"
 * @identifier _SafeStr_6693 = "_-I"
 * @identifier _SafeStr_6942 = "_-n4"
 * @identifier _SafeStr_7102 = "_-U2s"
 * @identifier _SafeStr_7336 = "_-F2T"
 * @identifier _SafeStr_7770 = "_-pR"
 * @identifier _SafeStr_8025 = "_-AK"
 * @identifier _SafeStr_8313 = "_-W1J"
 * @identifier _SafeStr_9756 = "_-W13"
 */
