package com.sulake.habbo.quest
{
   import _SafePkg_2010._SafeCls_3576;
   import _SafePkg_2411._SafeCls_3764;
   import _SafePkg_2411._SafeCls_2410;
   import _SafePkg_2563._SafeCls_3330;
   import _SafePkg_2563._SafeCls_2562;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.window.widgets._SafeCls_2433;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class AchievementsResolutionController implements _SafeCls_47
   {
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10579:String = "save_button";
      
      private static const _SafeStr_10510:String = "cancel_button";
      
      private static const _SafeStr_10470:String = "ok_button";
      
      private static const ELEM_DISABLED_INFO:String = "disabled.reason";
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_2110;
      
      private var _progressView:AchievementResolutionProgressView;
      
      private var _completedView:AchievementResolutionCompletedView;
      
      private var _stuffId:int;
      
      private var _SafeStr_6150:Vector.<_SafeCls_2410>;
      
      private var _selectedAchievementId:int = -1;
      
      private var _endTime:int = -1;
      
      public function AchievementsResolutionController(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
      }
      
      public function dispose() : void
      {
         var _loc1_:IItemGridWindow = null;
         _questEngine = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("achievements") as IItemGridWindow;
            if(_loc1_)
            {
               _loc1_.destroyGridItems();
            }
            if(_progressView)
            {
               _progressView.dispose();
               _progressView = null;
            }
            if(_completedView)
            {
               _completedView.dispose();
               _completedView = null;
            }
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onResolutionAchievements(param1:int, param2:Vector.<_SafeCls_2410>, param3:int) : void
      {
         _stuffId = param1;
         _SafeStr_6150 = param2;
         _endTime = param3;
         if(param2.length == 0)
         {
            return;
         }
         refresh();
         _window.visible = true;
         _selectedAchievementId = _SafeStr_6150[0].achievementId;
         populateAchievementGrid();
         selectAchievement(_selectedAchievementId);
      }
      
      public function onResolutionProgress(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int) : void
      {
         if(!_progressView)
         {
            _progressView = new AchievementResolutionProgressView(this);
         }
         _progressView.show(param1,param2,param3,param4,param5,param6);
      }
      
      public function onResolutionCompleted(param1:String, param2:String) : void
      {
         if(!_completedView)
         {
            _completedView = new AchievementResolutionCompletedView(this);
         }
         _completedView.show(param2,param1);
      }
      
      public function onLevelUp(param1:_SafeCls_3576) : void
      {
         if(_progressView && _progressView.visible && param1.type == _progressView.achievementId)
         {
            _questEngine.send(new _SafeCls_2562(_progressView.stuffId,0));
         }
      }
      
      public function onAchievement(param1:_SafeCls_3764) : void
      {
         if(_progressView && _progressView.visible && param1.achievementId == _progressView.achievementId)
         {
            _questEngine.send(new _SafeCls_2562(_progressView.stuffId,0));
         }
      }
      
      public function resetResolution(param1:int) : void
      {
         var title:String;
         var summary:String;
         var stuffId:int = param1;
         if(_progressView && _progressView.visible && stuffId == _progressView.stuffId)
         {
            title = "${resolution.reset.confirmation.title}";
            summary = "${resolution.reset.confirmation.text}";
            _questEngine.windowManager.confirm(title,summary,0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  _questEngine.send(new _SafeCls_3330(stuffId));
                  _questEngine.send(new _SafeCls_2562(_progressView.stuffId,0));
               }
            });
         }
      }
      
      private function refresh() : void
      {
         if(_window == null)
         {
            prepareWindow();
         }
         var _loc1_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName("countdown_widget"));
         var _loc2_:_SafeCls_2433 = _SafeCls_2433(_loc1_.widget);
         _loc2_.seconds = _endTime;
         _loc2_.running = true;
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_questEngine.getXmlWindow("AchievementsResolutions"));
         _window.findChildByTag("close").procedure = onWindowClose;
         _window.center();
         _window.visible = true;
         addClickListener("header_button_close");
         addClickListener("save_button");
         addClickListener("cancel_button");
      }
      
      private function onWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         var title:String;
         var summary:String;
         var event:WindowMouseEvent = param1;
         switch(event.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               close();
               break;
            case "save_button":
               title = "${resolution.confirmation.title}";
               summary = "${resolution.confirmation.text}";
               close();
               _questEngine.windowManager.confirm(title,summary,0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
               {
                  param1.dispose();
                  if(param2.type == "WE_OK")
                  {
                     _questEngine.send(new _SafeCls_2562(_stuffId,_selectedAchievementId));
                  }
                  else
                  {
                     _window.visible = true;
                  }
               });
               break;
            case "ok_button":
         }
      }
      
      public function isVisible() : Boolean
      {
         return _window && _window.visible;
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function populateAchievementGrid() : void
      {
         var _loc3_:_SafeCls_1828 = null;
         var _loc2_:IItemGridWindow = _window.findChildByName("achievements") as IItemGridWindow;
         _loc2_.destroyGridItems();
         var _loc4_:_SafeCls_1728 = _questEngine.getXmlWindow("AchievementSimple");
         for each(var _loc1_ in _SafeStr_6150)
         {
            _loc3_ = _loc4_.clone() as _SafeCls_1828;
            _loc3_.id = _loc1_.achievementId;
            refreshBadgeImage(_loc3_,_loc1_);
            _loc3_.findChildByName("bg_region").procedure = onSelectAchievementProc;
            _loc3_.findChildByName("bg_selected_bitmap").visible = false;
            _loc2_.addGridItem(_loc3_);
         }
      }
      
      private function hiliteGridItem(param1:int, param2:Boolean) : void
      {
         var _loc4_:IItemGridWindow = _window.findChildByName("achievements") as IItemGridWindow;
         var _loc3_:_SafeCls_1828 = _loc4_.getGridItemByID(param1) as _SafeCls_1828;
         if(_loc3_)
         {
            _loc3_.findChildByName("bg_selected_bitmap").visible = param2;
         }
      }
      
      private function selectAchievement(param1:int) : void
      {
         if(_selectedAchievementId != -1)
         {
            hiliteGridItem(_selectedAchievementId,false);
         }
         var _loc2_:_SafeCls_2410 = findAchievement(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _selectedAchievementId = param1;
         hiliteGridItem(_selectedAchievementId,true);
         _window.findChildByName("achievement.name").caption = _questEngine.localization.getBadgeName(_loc2_.badgeId);
         _window.findChildByName("achievement.description").caption = _questEngine.localization.getBadgeDesc(_loc2_.badgeId);
         _window.findChildByName("achievement.level").caption = _loc2_.level.toString();
         _questEngine.localization.registerParameter("resolution.achievement.target.value","level",_loc2_.requiredLevel.toString());
         refreshBadgeImageLarge(_loc2_);
         _loc2_.enabled ? enable() : disable(_loc2_.state);
      }
      
      private function disable(param1:int) : void
      {
         _window.setVisibleChildren(false,["save_button"]);
         _window.setVisibleChildren(true,["disabled.reason"]);
         _window.findChildByName("disabled.reason").caption = "${resolution.disabled." + param1 + "}";
      }
      
      public function enable() : void
      {
         _window.setVisibleChildren(true,["save_button"]);
         _window.setVisibleChildren(false,["disabled.reason"]);
      }
      
      private function onSelectAchievementProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         selectAchievement(param2.parent.id);
      }
      
      private function refreshBadgeImage(param1:_SafeCls_1828, param2:_SafeCls_2410) : void
      {
         var _loc4_:_SafeCls_2270 = param1.findChildByName("achievement_pic_bitmap") as _SafeCls_2270;
         var _loc3_:_SafeCls_2654 = _loc4_.widget as _SafeCls_2654;
         if(param2 == null)
         {
            _loc4_.visible = false;
            return;
         }
         IStaticBitmapWrapperWindow(_SafeCls_1828(_loc4_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc3_.badgeId = param2.badgeId;
         _loc3_.greyscale = !param2.enabled;
         _loc4_.visible = true;
      }
      
      private function refreshBadgeImageLarge(param1:_SafeCls_2410) : void
      {
         var _loc3_:_SafeCls_2270 = _window.findChildByName("achievement_badge") as _SafeCls_2270;
         var _loc2_:_SafeCls_2654 = _loc3_.widget as _SafeCls_2654;
         IStaticBitmapWrapperWindow(_SafeCls_1828(_loc3_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc2_.badgeId = param1.badgeId;
         _loc2_.greyscale = !param1.enabled;
         _loc3_.visible = true;
      }
      
      private function findAchievement(param1:int) : _SafeCls_2410
      {
         for each(var _loc2_ in _SafeStr_6150)
         {
            if(_loc2_.achievementId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get questEngine() : HabboQuestEngine
      {
         return _questEngine;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2410 = "_-qM"
 * @identifier _SafeCls_2433 = "_-f1n"
 * @identifier _SafeCls_2562 = "_-iU"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3330 = "_-aJ"
 * @identifier _SafeCls_3576 = "_-z1m"
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_2563 = "_-fe"
 * @identifier _SafeStr_6150 = "_-C1c"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10510 = "_-t1i"
 * @identifier _SafeStr_10579 = "_-JT"
 */
