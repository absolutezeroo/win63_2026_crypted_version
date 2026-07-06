package com.sulake.habbo.quest
{
   import _SafePkg_2411._SafeCls_3764;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_3288._SafeCls_3287;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AchievementController implements _SafeCls_47, _SafeCls_64
   {
      
      private static const CATEGORIES_COLUMN_COUNT:int = 3;
      
      private static const CATEGORY_SPACING_X:int = 8;
      
      private static const CATEGORY_SPACING_Y:int = 5;
      
      private static const CATEGORY_SPACING_TOP:int = 6;
      
      private static const CATEGORY_ROWS_MAX:int = 3;
      
      private static const ACHIEVEMENT_ROWS_MIN:int = 2;
      
      private static const ACHIEVEMENT_ROWS_MAX:int = 4;
      
      private static const ACHIEVEMENT_COLUMNS:int = 6;
      
      private static const IN_LEVEL_PROGRESS_BAR_WIDTH:int = 180;
      
      private static const TOTAL_PROGRESS_BAR_WIDTH:int = 246;
      
      private static const _SafeStr_11686:uint = 12910463;
      
      private static const _SafeStr_10638:int = 45;
      
      private static const _SafeStr_11017:int = 20;
      
      private static const ACHIEVEMENT_TOP_SPACING:int = 3;
      
      private static const IN_LEVEL_PROGRESS_BAR_LOC:Point = new Point(115,93);
      
      private static const TOTAL_PROGRESS_BAR_LOC:Point = new Point(72,1);
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5361:_SafeCls_1828;
      
      private var _SafeStr_6424:_SafeCls_1828;
      
      private var _SafeStr_5266:_SafeCls_1828;
      
      private var _SafeStr_6309:_SafeCls_1828;
      
      private var _SafeStr_6653:_SafeCls_1828;
      
      private var _categories:AchievementCategories;
      
      private var _SafeStr_4689:AchievementCategory;
      
      private var _SafeStr_4628:_SafeCls_3764;
      
      private var _SafeStr_5595:Timer;
      
      private var _badgeImages:Dictionary = new Dictionary();
      
      private var _SafeStr_5842:ProgressBar;
      
      private var _SafeStr_5913:ProgressBar;
      
      private var _pendingCategorySelect:String = null;
      
      private var _SafeStr_7067:_SafeCls_3764;
      
      private var _SafeStr_5994:Timer;
      
      private var _badgeYPositionFixes:Dictionary = new Dictionary();
      
      private var _SafeStr_8325:Boolean;
      
      private var _SafeStr_5268:Dictionary = new Dictionary();
      
      public function AchievementController(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _SafeStr_5595 = new Timer(100,1);
         _SafeStr_5595.addEventListener("timer",doBadgeRefresh);
         _SafeStr_5994 = new Timer(2000,1);
         _SafeStr_5994.addEventListener("timer",switchIntoPendingLevel);
         _badgeYPositionFixes[16] = 1;
         _badgeYPositionFixes[28] = 6;
         _badgeYPositionFixes[38] = 4;
         _badgeYPositionFixes[39] = 3;
         _badgeYPositionFixes[40] = 1;
      }
      
      public static function moveAllChildrenToColumn(param1:_SafeCls_1828, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_1728 = null;
         while(_loc4_ < param1.numChildren)
         {
            _loc5_ = param1.getChildAt(_loc4_);
            if(_loc5_ != null && _loc5_.visible && _loc5_.height > 0)
            {
               _loc5_.y = param2;
               param2 += _loc5_.height + param3;
            }
            _loc4_++;
         }
      }
      
      public static function getLowestPoint(param1:_SafeCls_1828) : int
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_1728 = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc2_);
            if(_loc4_.visible)
            {
               _loc3_ = Math.max(_loc3_,_loc4_.y + _loc4_.height);
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         _badgeImages = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5595)
         {
            _SafeStr_5595.removeEventListener("timer",doBadgeRefresh);
            _SafeStr_5595.reset();
            _SafeStr_5595 = null;
         }
         if(_SafeStr_5994)
         {
            _SafeStr_5994.removeEventListener("timer",switchIntoPendingLevel);
            _SafeStr_5994.reset();
            _SafeStr_5994 = null;
         }
         if(_SafeStr_5842)
         {
            _SafeStr_5842.dispose();
            _SafeStr_5842 = null;
         }
         if(_SafeStr_5913)
         {
            _SafeStr_5913.dispose();
            _SafeStr_5913 = null;
         }
         _SafeStr_5361 = null;
         _SafeStr_5266 = null;
         _SafeStr_5266 = null;
         _SafeStr_6309 = null;
         _SafeStr_6653 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function isVisible() : Boolean
      {
         return _window && _window.visible;
      }
      
      public function close() : void
      {
         _SafeStr_5268 = new Dictionary();
         broadcastUnseenAchievementsCount();
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function broadcastUnseenAchievementsCount() : void
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_5268)
         {
            if(!isSkippedForUnseenBroadcast(_loc1_.badgeId))
            {
               _loc2_++;
            }
         }
      }
      
      public function onRoomExit() : void
      {
         this.close();
      }
      
      public function onToolbarClick() : void
      {
         if(isVisible())
         {
            close();
         }
         else
         {
            show();
         }
      }
      
      public function ensureAchievementsInitialized() : void
      {
         if(_categories == null)
         {
            _questEngine.send(new _SafeCls_3287());
         }
      }
      
      public function show() : void
      {
         if(_categories == null)
         {
            _questEngine.send(new _SafeCls_3287());
            _SafeStr_8325 = true;
         }
         else
         {
            refresh();
            this._window.visible = true;
            this._window.activate();
         }
      }
      
      public function onAchievements(param1:Array, param2:String) : void
      {
         if(_categories == null)
         {
            _categories = new AchievementCategories(param1,_questEngine);
         }
         if(!_SafeStr_8325)
         {
            return;
         }
         _SafeStr_8325 = false;
         refresh();
         this._window.visible = true;
         this._window.activate();
         var _loc3_:String = _pendingCategorySelect == null ? param2 : _pendingCategorySelect;
         var _loc4_:AchievementCategory = _categories.getCategoryByCode(_loc3_);
         if(_loc4_ != null)
         {
            pickCategory(_loc4_);
            _pendingCategorySelect = null;
         }
      }
      
      public function onAchievement(param1:_SafeCls_3764) : void
      {
         var _loc2_:Boolean = false;
         if(_categories != null)
         {
            _loc2_ = _SafeStr_4628 && _SafeStr_4628.achievementId == param1.achievementId;
            if(!_loc2_ && !(param1.achievementId in _SafeStr_5268))
            {
               _SafeStr_5268[param1.achievementId] = param1;
               broadcastUnseenAchievementsCount();
            }
            if(_loc2_ && param1.level > _SafeStr_4628.level)
            {
               _SafeStr_4628.setMaxProgress();
               _SafeStr_7067 = param1;
               _SafeStr_5994.start();
            }
            else
            {
               _categories.update(param1);
               if(_loc2_)
               {
                  _SafeStr_4628 = param1;
               }
            }
            if(_window && _window.visible)
            {
               refresh();
            }
         }
      }
      
      private function getCategoryUnseenCount(param1:String) : int
      {
         var _loc3_:int = 0;
         for each(var _loc2_ in _SafeStr_5268)
         {
            if(_loc2_.category == param1)
            {
               _loc3_++;
            }
         }
         return _loc3_;
      }
      
      private function refresh() : void
      {
         prepareWindow();
         refreshCategoryList();
         refreshCategoryListFooter();
         refreshAchievementsHeader();
         refreshAchievementList();
         refreshAchievementDetails();
         moveAllChildrenToColumn(_window.content,0,4);
         _window.height = getLowestPoint(_window.content) + 45;
      }
      
      private function refreshCategoryList() : void
      {
         var _loc3_:int = 0;
         var _loc4_:AchievementCategory = null;
         var _loc1_:Boolean = false;
         if(_SafeStr_4689 != null)
         {
            _SafeStr_5361.visible = false;
            return;
         }
         _SafeStr_5361.visible = true;
         var _loc2_:Vector.<AchievementCategory> = _categories.categoryList;
         _loc3_ = 0;
         while(true)
         {
            if(_loc3_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc3_];
               if(_loc4_.visibleInList())
               {
                  refreshCategoryEntry(_loc3_,_loc4_);
               }
            }
            else
            {
               _loc1_ = refreshCategoryEntry(_loc3_,null);
               if(_loc1_)
               {
                  break;
               }
            }
            _loc3_++;
         }
         _SafeStr_5361.height = getLowestPoint(_SafeStr_5361);
      }
      
      private function refreshCategoryListFooter() : void
      {
         if(_SafeStr_4689 != null)
         {
            _SafeStr_6653.visible = false;
            return;
         }
         _SafeStr_6653.visible = true;
         _SafeStr_5913.refresh(_categories.getProgress(),_categories.getMaxProgress(),0,0);
      }
      
      private function achievementIsVisible(param1:_SafeCls_3764) : Boolean
      {
         if(_SafeStr_4689 == null || _SafeStr_4689.code != "wired_games")
         {
            return true;
         }
         var _loc4_:String = param1.code;
         if(_loc4_.indexOf("WF_") != 0)
         {
            return false;
         }
         _loc4_ = _loc4_.substr(3);
         var _loc3_:Vector.<String> = _questEngine.wired.achievementsInRoom;
         for each(var _loc2_ in _loc3_)
         {
            if(_loc2_ == _loc4_)
            {
               return true;
            }
         }
         return false;
      }
      
      private function refreshAchievementList() : void
      {
         var _loc7_:int = 0;
         var _loc5_:_SafeCls_3764 = null;
         var _loc3_:Boolean = false;
         var _loc2_:_SafeCls_1728 = _window.findChildByName("achievements_list");
         if(_SafeStr_4689 == null)
         {
            _loc2_.visible = false;
            return;
         }
         _loc2_.visible = true;
         _SafeCls_51.log(_SafeStr_4689.code + " has " + _SafeStr_4689.achievements.length + " achievements");
         var _loc6_:Vector.<_SafeCls_3764> = _SafeStr_4689.achievements;
         while(_SafeStr_6424.numChildren > 0)
         {
            _SafeStr_6424.removeChildAt(0);
         }
         var _loc4_:int = 0;
         _loc7_ = 0;
         while(true)
         {
            if(_loc7_ < _loc6_.length)
            {
               _loc5_ = _loc6_[_loc7_];
               if(achievementIsVisible(_loc5_))
               {
                  refreshAchievementEntry(_loc4_,_loc5_);
                  _loc4_ += 1;
               }
            }
            else
            {
               _loc3_ = refreshAchievementEntry(_loc4_,null);
               _loc4_ += 1;
               if(_loc3_)
               {
                  break;
               }
            }
            _loc7_++;
         }
         _SafeStr_6424.height = getLowestPoint(_SafeStr_6424);
         _loc2_.height = _SafeStr_6424.height + 1;
         _window.findChildByName("achievements_scrollarea").height = _loc2_.height;
         var _loc1_:_SafeCls_1728 = _window.findChildByName("achievements_scrollbar");
         _loc1_.visible = achievementsNeedScrolling;
         _loc1_.height = _loc2_.height;
      }
      
      private function refreshAchievementsHeader() : void
      {
         if(_SafeStr_4689 == null)
         {
            _SafeStr_6309.visible = false;
            return;
         }
         _SafeStr_6309.visible = true;
         _SafeStr_6309.findChildByName("category_name_txt").caption = _questEngine.getAchievementCategoryName(_SafeStr_4689.code);
         _questEngine.localization.registerParameter("achievements.details.categoryprogress","progress",_SafeStr_4689.getProgress().toString());
         _questEngine.localization.registerParameter("achievements.details.categoryprogress","limit",_SafeStr_4689.getMaxProgress().toString());
         _questEngine.setupAchievementCategoryImage(_SafeStr_6309,_SafeStr_4689,false);
      }
      
      private function refreshAchievementDetails() : void
      {
         if(_SafeStr_4628 == null)
         {
            _SafeStr_5266.visible = false;
            return;
         }
         _SafeStr_5266.visible = true;
         var _loc2_:String = getAchievedBadgeId(_SafeStr_4628);
         _SafeStr_5266.findChildByName("achievement_name_txt").caption = _questEngine.localization.getBadgeName(_loc2_);
         var _loc1_:String = _questEngine.localization.getBadgeDesc(_loc2_);
         _SafeStr_5266.findChildByName("achievement_desc_txt").caption = _loc1_ == null ? "" : _loc1_;
         _questEngine.localization.registerParameter("achievements.details.level","level",_SafeStr_4628.finalLevel ? _SafeStr_4628.level.toString() : (_SafeStr_4628.level - 1).toString());
         _questEngine.localization.registerParameter("achievements.details.level","limit",_SafeStr_4628.levelCount.toString());
         _questEngine.refreshReward(!_SafeStr_4628.finalLevel,_SafeStr_5266,_SafeStr_4628.levelRewardPointType,_SafeStr_4628.levelRewardPoints);
         refreshBadgeImageLarge(_SafeStr_5266,_SafeStr_4628);
         _SafeStr_5842.refresh(_SafeStr_4628.currentPoints,_SafeStr_4628.scoreLimit,_SafeStr_4628.achievementId * 10000 + _SafeStr_4628.level,_SafeStr_4628.scoreAtStartOfLevel);
         _SafeStr_5842.visible = _SafeStr_4628.displayMethod != 1 && !_SafeStr_4628.finalLevel;
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_questEngine.getXmlWindow("Achievements"));
         _window.findChildByTag("close").procedure = onWindowClose;
         _window.findChildByName("back_button").procedure = onBack;
         _window.center();
         _window.y = 20;
         _SafeStr_5361 = _SafeCls_1828(_window.findChildByName("categories_cont"));
         _SafeStr_6309 = _SafeCls_1828(_window.findChildByName("achievements_header_cont"));
         _SafeStr_6424 = _SafeCls_1828(_window.findChildByName("achievements_cont"));
         _SafeStr_5266 = _SafeCls_1828(_window.findChildByName("achievement_cont"));
         _SafeStr_6653 = _SafeCls_1828(_window.findChildByName("categories_footer_cont"));
         _SafeStr_5842 = new ProgressBar(_questEngine,_SafeStr_5266,180,"achievements.details.progress",true,IN_LEVEL_PROGRESS_BAR_LOC);
         _SafeStr_5913 = new ProgressBar(_questEngine,_SafeStr_6653,246,"achievements.categories.totalprogress",true,TOTAL_PROGRESS_BAR_LOC);
      }
      
      private function refreshCategoryEntry(param1:int, param2:AchievementCategory) : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_5361.getChildByName(param1.toString()));
         var _loc4_:int = Math.floor(param1 / 3);
         var _loc6_:Boolean = _loc4_ < 3;
         if(_loc3_ == null)
         {
            if(param2 == null && !_loc6_)
            {
               return true;
            }
            _loc3_ = _SafeCls_1828(_questEngine.getXmlWindow("AchievementCategory"));
            _loc3_.name = param1.toString();
            _SafeStr_5361.addChild(_loc3_);
            _loc3_.findChildByName("category_region").procedure = onSelectCategory;
            _loc3_.x = (_loc3_.width + 8) * (param1 % 3);
            _loc3_.y = (_loc3_.height + 5) * Math.floor(param1 / 3) + 6;
         }
         _loc3_.findChildByName("category_region").id = param1;
         _loc3_.findChildByName("category_region").visible = param2 != null;
         _loc3_.findChildByName("category_bg_inact").visible = param2 == null;
         _loc3_.findChildByName("category_bg_act").visible = param2 != null;
         _loc3_.findChildByName("category_bg_act_hover").visible = false;
         _loc3_.findChildByName("header_txt").visible = param2 != null;
         _loc3_.findChildByName("completion_txt").visible = param2 != null;
         _loc3_.findChildByName("category_pic_bitmap").visible = param2 != null;
         _loc3_.findChildByName("unseen_count_border").visible = false;
         if(param2)
         {
            _loc3_.findChildByName("header_txt").caption = _questEngine.getAchievementCategoryName(param2.code);
            _loc3_.findChildByName("completion_txt").caption = param2.getProgress() + "/" + param2.getMaxProgress();
            _questEngine.setupAchievementCategoryImage(_loc3_,param2,true);
            _loc5_ = getCategoryUnseenCount(param2.code);
            if(_loc5_ > 0)
            {
               _loc3_.findChildByName("unseen_count_border").visible = true;
               _loc3_.findChildByName("unseen_count").caption = _loc5_.toString();
            }
            _loc3_.visible = true;
         }
         else
         {
            _loc3_.visible = _loc6_;
         }
         return false;
      }
      
      private function refreshAchievementEntry(param1:int, param2:_SafeCls_3764) : Boolean
      {
         var _loc5_:int = param1 / achievementsColumnCount;
         var _loc8_:Boolean = _loc5_ < 2;
         if(param2 == null && !_loc8_)
         {
            return true;
         }
         var _loc3_:_SafeCls_1828 = _questEngine.getXmlWindow("Achievement") as _SafeCls_1828;
         _SafeStr_6424.addChild(_loc3_);
         _loc3_.x = (_loc3_.width + (achievementsNeedScrolling ? 5 : 0)) * (param1 % achievementsColumnCount);
         _SafeCls_51.log("Refreshing " + param1 + " where count is " + _SafeStr_4689.achievements.length + ", row=" + _loc5_ + ", column=" + param1 % achievementsColumnCount);
         _loc3_.y = _loc3_.height * _loc5_ + 3;
         _loc3_.findChildByName("bg_region").procedure = onSelectAchievement;
         var _loc6_:_SafeCls_1728 = _loc3_.findChildByName("bg_region");
         _loc6_.id = param1;
         _loc6_.visible = param2 != null;
         var _loc4_:_SafeCls_1728 = _loc3_.findChildByName("bg_unselected_bitmap");
         var _loc7_:_SafeCls_1728 = _loc3_.findChildByName("bg_selected_bitmap");
         this.refreshBadgeImage(_loc3_,param2);
         _loc4_.color = param2 != null && param2.achievementId in _SafeStr_5268 ? 12910463 : 16777215;
         if(param2)
         {
            _loc4_.visible = param2 != _SafeStr_4628;
            _loc7_.visible = param2 == _SafeStr_4628;
            _loc3_.visible = true;
         }
         else if(_loc8_)
         {
            _loc7_.visible = false;
            _loc4_.visible = true;
            _loc3_.visible = true;
         }
         else
         {
            _loc3_.visible = false;
         }
         return false;
      }
      
      private function onWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      private function onSelectCategory(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = param2.id;
         _SafeCls_51.log("Category index: " + _loc3_);
         if(param1.type == "WME_CLICK")
         {
            pickCategory(_categories.categoryList[_loc3_]);
         }
         else if(param1.type == "WME_OUT")
         {
            refreshMouseOver(-999);
         }
         else if(param1.type == "WME_OVER")
         {
            refreshMouseOver(_loc3_);
         }
      }
      
      private function pickCategory(param1:AchievementCategory) : void
      {
         _SafeStr_4689 = param1;
         _SafeStr_4628 = _SafeStr_4689.achievements[0];
         _SafeCls_51.log("Category: " + _SafeStr_4689.code);
         this.refresh();
         _questEngine.send(new _SafeCls_2175("Achievements",_SafeStr_4689.code,"Category selected"));
      }
      
      public function selectCategoryInternalLink(param1:String) : void
      {
         var _loc2_:AchievementCategory = _categories != null ? _categories.getCategoryByCode(param1) : null;
         if(_loc2_ != null)
         {
            pickCategory(_loc2_);
         }
         else
         {
            _pendingCategorySelect = param1;
         }
      }
      
      private function refreshMouseOver(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:_SafeCls_1828 = null;
         var _loc5_:_SafeCls_1728 = null;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_5361.numChildren)
         {
            _loc2_ = _loc4_ == param1;
            _loc3_ = _SafeCls_1828(_SafeStr_5361.getChildAt(_loc4_));
            _loc3_.findChildByName("category_bg_act").visible = !_loc2_ && _loc4_ < _categories.categoryList.length;
            _loc3_.findChildByName("category_bg_act_hover").visible = _loc2_;
            _loc5_ = _loc3_.findChildByName("hover_container");
            _loc5_.x = _loc2_ ? 0 : 1;
            _loc5_.y = _loc2_ ? 0 : 1;
            _loc4_++;
         }
      }
      
      private function onSelectAchievement(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:int = param2.id;
         _SafeStr_4628 = _SafeStr_4689.achievements[_loc3_];
         this.refresh();
         _questEngine.send(new _SafeCls_2175("Achievements",_SafeStr_4628.achievementId.toString(),"Achievement selected"));
      }
      
      private function onBack(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:Array = null;
         var _loc3_:* = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_SafeStr_4689 != null)
         {
            _loc4_ = [];
            for each(_loc3_ in _SafeStr_5268)
            {
               if(_loc3_.category != _SafeStr_4689.code)
               {
                  _loc4_.push(_loc3_);
               }
            }
            _SafeStr_5268 = new Dictionary();
            for each(_loc3_ in _loc4_)
            {
               _SafeStr_5268[_loc3_.achievementId] = _loc3_;
            }
            broadcastUnseenAchievementsCount();
         }
         _SafeStr_4689 = null;
         _SafeStr_4628 = null;
         this.refresh();
      }
      
      private function refreshBadgeImage(param1:_SafeCls_1828, param2:_SafeCls_3764) : void
      {
         var _loc4_:_SafeCls_2270 = param1.findChildByName("achievement_pic_bitmap") as _SafeCls_2270;
         var _loc3_:_SafeCls_2654 = _loc4_.widget as _SafeCls_2654;
         if(param2 == null)
         {
            _loc4_.visible = false;
            return;
         }
         IStaticBitmapWrapperWindow(_SafeCls_1828(_loc4_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc3_.badgeId = getAchievedBadgeId(param2);
         _loc3_.greyscale = !param2.firstLevelAchieved;
         _loc4_.visible = true;
      }
      
      private function refreshBadgeImageLarge(param1:_SafeCls_1828, param2:_SafeCls_3764) : void
      {
         var _loc4_:_SafeCls_2270 = param1.findChildByName("achievement_pic_bitmap") as _SafeCls_2270;
         var _loc3_:_SafeCls_2654 = _loc4_.widget as _SafeCls_2654;
         IStaticBitmapWrapperWindow(_SafeCls_1828(_loc4_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc3_.badgeId = getAchievedBadgeId(param2);
         _loc3_.greyscale = !param2.firstLevelAchieved;
         _loc4_.visible = true;
      }
      
      private function doBadgeRefresh(param1:TimerEvent) : void
      {
         this._SafeStr_5595.reset();
         this.refresh();
      }
      
      private function switchIntoPendingLevel(param1:TimerEvent) : void
      {
         _SafeStr_4628 = _SafeStr_7067;
         _categories.update(_SafeStr_7067);
         _SafeStr_7067 = null;
         this.refresh();
      }
      
      public function onBadgeImageReady(param1:BadgeImageReadyEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         this._badgeImages[param1.badgeId] = param1.badgeImage;
         if(!this._SafeStr_5595.running)
         {
            this._SafeStr_5595.start();
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_5842 != null)
         {
            _SafeStr_5842.updateView(param1);
         }
         if(_SafeStr_5913 != null)
         {
            _SafeStr_5913.updateView(param1);
         }
      }
      
      private function getAchievedBadgeId(param1:_SafeCls_3764) : String
      {
         if(param1.levelCount == 1)
         {
            return param1.badgeId;
         }
         return param1.finalLevel ? param1.badgeId : _questEngine.localization.getPreviousLevelBadgeId(param1.badgeId);
      }
      
      private function getPositionFix(param1:int) : int
      {
         return _badgeYPositionFixes[param1] ? _badgeYPositionFixes[param1] : 0;
      }
      
      private function get achievementsColumnCount() : int
      {
         if(achievementsNeedScrolling)
         {
            return 6 - 1;
         }
         return 6;
      }
      
      private function get achievementsNeedScrolling() : Boolean
      {
         return _SafeStr_4689 != null && _SafeStr_4689.achievements.length > 4 * 6;
      }
      
      private function isSkippedForUnseenBroadcast(param1:String) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Array = _questEngine.getProperty("toolbar.unseen_notification.skipped_badge_ids").split(",");
         for each(var _loc2_ in _loc4_)
         {
            if(param1.search(_loc2_) != -1)
            {
               _loc3_ = true;
               break;
            }
         }
         return _loc3_;
      }
      
      public function getAchievementLevel(param1:String, param2:String) : int
      {
         var _loc4_:AchievementCategory = null;
         if(_categories != null)
         {
            _loc4_ = _categories.getCategoryByCode(param1);
            if(_loc4_ != null)
            {
               for each(var _loc3_ in _loc4_.achievements)
               {
                  if(_loc3_.badgeId.indexOf(param2) == 0)
                  {
                     return _loc3_.finalLevel ? _loc3_.level : Math.max(0,_loc3_.level - 1);
                  }
               }
            }
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3287 = "_-r0"
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_3288 = "_-j19"
 * @identifier _SafeStr_4628 = "_-R2H"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_5266 = "_-Z2F"
 * @identifier _SafeStr_5268 = "_-z1i"
 * @identifier _SafeStr_5361 = "_-O15"
 * @identifier _SafeStr_5595 = "_-213"
 * @identifier _SafeStr_5842 = "_-U1R"
 * @identifier _SafeStr_5913 = "_-q7"
 * @identifier _SafeStr_5994 = "_-G2C"
 * @identifier _SafeStr_6309 = "_-E2Z"
 * @identifier _SafeStr_6424 = "_-K6"
 * @identifier _SafeStr_6653 = "_-p10"
 * @identifier _SafeStr_7067 = "_-O1g"
 * @identifier _SafeStr_8325 = "_-h1I"
 * @identifier _SafeStr_10638 = "_-Ig"
 * @identifier _SafeStr_11017 = "_-b1B"
 * @identifier _SafeStr_11686 = "_-2f"
 */
