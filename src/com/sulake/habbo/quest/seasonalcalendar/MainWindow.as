package com.sulake.habbo.quest.seasonalcalendar
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.quest.QuestTracker;
   import com.sulake.habbo.quest.events.QuestCompletedEvent;
   import com.sulake.habbo.quest.events.QuestsListEvent;
   import com.sulake.habbo.utils.WindowToggle;
   
   public class MainWindow implements _SafeCls_47
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5307:WindowToggle;
      
      private var _calendar:Calendar;
      
      private var _SafeStr_5715:CatalogPromo;
      
      private var _SafeStr_6182:RareTeaser;
      
      private var _SafeStr_9219:Boolean = false;
      
      private var _SafeStr_7144:int;
      
      public function MainWindow(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _calendar = new Calendar(_questEngine,this);
         _SafeStr_5715 = new CatalogPromo(_questEngine,this);
         _SafeStr_6182 = new RareTeaser(_questEngine);
         _questEngine.events.addEventListener("qe_quests_seasonal",onSeasonalQuests);
         _questEngine.events.addEventListener("qce_seasonal",onSeasonalQuestCompleted);
      }
      
      public function dispose() : void
      {
         if(_questEngine)
         {
            _questEngine.events.removeEventListener("qe_quests_seasonal",onSeasonalQuests);
            _questEngine.events.removeEventListener("qce_seasonal",onSeasonalQuestCompleted);
            _questEngine = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5307)
         {
            _SafeStr_5307.dispose();
            _SafeStr_5307 = null;
         }
         if(_calendar)
         {
            _calendar.close();
            _calendar.dispose();
            _calendar = null;
         }
         if(_SafeStr_5715)
         {
            _SafeStr_5715.dispose();
            _SafeStr_5715 = null;
         }
         if(_SafeStr_6182)
         {
            _SafeStr_6182.dispose();
            _SafeStr_6182 = null;
         }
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
         if(_calendar)
         {
            _calendar.close();
         }
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      public function onRoomExit() : void
      {
         this.close();
      }
      
      public function onToolbarClick() : void
      {
         if(!_window)
         {
            _questEngine.requestSeasonalQuests();
            return;
         }
         if(!_SafeStr_5307 || _SafeStr_5307.disposed)
         {
            _SafeStr_5307 = new WindowToggle(_window,_window.desktop,_questEngine.requestSeasonalQuests,close);
         }
         _SafeStr_5307.toggle();
      }
      
      public function getCalendarImageGalleryHost() : String
      {
         var _loc1_:String = _questEngine.getSeasonalCampaignCodePrefix();
         return _questEngine.configuration.getProperty("image.library.url") + _loc1_ + "_quest_calendar/";
      }
      
      public function onQuests(param1:Array, param2:Boolean) : void
      {
         if(!this.isVisible() && !param2)
         {
            return;
         }
         _SafeStr_7144 = resolveCurrentDay(param1);
         _calendar.onQuests(param1);
         refresh();
         if(param2)
         {
            this._window.visible = true;
            this._window.activate();
         }
      }
      
      private function onSeasonalQuests(param1:QuestsListEvent) : void
      {
         this.onQuests(param1.quests,true);
      }
      
      private function onSeasonalQuestCompleted(param1:QuestCompletedEvent) : void
      {
         var _loc2_:QuestTracker = _questEngine.questController.getTracker(param1.questData.campaignChainCode);
         if(_loc2_ != null)
         {
            _loc2_.forceWindowCloseAfterAnimationsFinished();
         }
         _questEngine.requestSeasonalQuests();
      }
      
      public function onActivityPoints(param1:int, param2:int) : void
      {
         _SafeStr_5715.onActivityPoints(param1,param2);
      }
      
      private function resolveCurrentDay(param1:Array) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in param1)
         {
            if(_questEngine.isSeasonalQuest(_loc3_))
            {
               _loc2_ = Math.max(_loc2_,_loc3_.sortOrder);
            }
         }
         return _loc2_;
      }
      
      private function refresh() : void
      {
         prepareWindow();
         _calendar.refresh();
         _SafeStr_5715.refresh();
         _SafeStr_6182.refresh();
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_questEngine.getXmlWindow("SeasonalCalendar"));
         var _loc1_:String = "quests." + _questEngine.getSeasonalCampaignCodePrefix() + ".title";
         _window.caption = _questEngine.localization.getLocalizationWithParams(_loc1_,_loc1_);
         _window.findChildByTag("close").procedure = onWindowClose;
         _calendar.prepare(_window);
         _SafeStr_5715.prepare(_window);
         _SafeStr_6182.prepare(_window);
         _window.center();
      }
      
      private function onWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      public function get currentDay() : int
      {
         return _SafeStr_7144;
      }
      
      public function get catalogPromo() : CatalogPromo
      {
         return _SafeStr_5715;
      }
      
      public function update(param1:uint) : void
      {
         if(_questEngine.configuration != null && _questEngine.isFirstLoginOfDay && !_SafeStr_9219 && _questEngine.isSeasonalCalendarEnabled())
         {
            _questEngine.requestSeasonalQuests();
            _SafeStr_9219 = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_5307 = "_-M14"
 * @identifier _SafeStr_5715 = "_-re"
 * @identifier _SafeStr_6182 = "_-bE"
 * @identifier _SafeStr_7144 = "_-o18"
 * @identifier _SafeStr_9219 = "_-Aj"
 */
