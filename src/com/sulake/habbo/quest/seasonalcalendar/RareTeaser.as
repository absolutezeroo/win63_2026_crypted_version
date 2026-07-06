package com.sulake.habbo.quest.seasonalcalendar
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.quest.HabboQuestEngine;
   
   public class RareTeaser implements _SafeCls_47
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_7489:Array;
      
      private var _SafeStr_8893:Array;
      
      private var _pages:Array;
      
      public function RareTeaser(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         _window = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function prepare(param1:_SafeCls_2110) : void
      {
         var _loc2_:int = 0;
         _SafeStr_7489 = parseInts("quests.seasonalcalendar.rareteaser.days");
         _SafeStr_8893 = parseStrings("quests.seasonalcalendar.rareteaser.images");
         _pages = parseStrings("quests.seasonalcalendar.rareteaser.pages");
         _window = _SafeCls_1828(param1.findChildByName("rare_teaser_cont"));
         _loc2_ = 1;
         while(_loc2_ <= _SafeStr_7489.length)
         {
            getFurniPic(_loc2_).assetUri = _questEngine.questController.seasonalCalendarWindow.getCalendarImageGalleryHost() + _SafeStr_8893[_loc2_ - 1] + ".png";
            _loc2_++;
         }
         getClickRegion(1).procedure = onFirstSlot;
         getClickRegion(2).procedure = onSecondSlot;
         getClickRegion(3).procedure = onThirdSlot;
      }
      
      private function parseInts(param1:String) : Array
      {
         var _loc4_:String = _questEngine.localization.getLocalization(param1,"");
         var _loc3_:Array = _loc4_.split(",");
         var _loc2_:Array = [];
         for each(var _loc5_ in _loc3_)
         {
            if(!isNaN(Number(_loc5_)))
            {
               _loc2_.push(int(_loc5_));
            }
         }
         return _loc2_;
      }
      
      private function parseStrings(param1:String) : Array
      {
         var _loc4_:String = _questEngine.localization.getLocalization(param1,"");
         var _loc3_:Array = _loc4_.split(",");
         var _loc2_:Array = [];
         for each(var _loc5_ in _loc3_)
         {
            if(_loc5_ != "")
            {
               _loc2_.push(_loc5_);
            }
         }
         return _loc2_;
      }
      
      private function getFurniPic(param1:int) : IStaticBitmapWrapperWindow
      {
         return getRare(param1).findChildByName("furni_pic") as IStaticBitmapWrapperWindow;
      }
      
      private function getLockIcon(param1:int) : _SafeCls_1728
      {
         return getRare(param1).findChildByName("locked_icon");
      }
      
      private function getLockedBg(param1:int) : _SafeCls_1728
      {
         return getRare(param1).findChildByName("locked_bg");
      }
      
      private function getOpenBg(param1:int) : _SafeCls_1728
      {
         return getRare(param1).findChildByName("open_bg");
      }
      
      private function getClickRegion(param1:int) : _SafeCls_1728
      {
         return getRare(param1).findChildByName("click_region");
      }
      
      private function getRare(param1:int) : _SafeCls_1828
      {
         return _SafeCls_1828(_window.findChildByName("rare_cont_" + param1));
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc1_:int = _questEngine.questController.seasonalCalendarWindow.currentDay;
         var _loc2_:int = -1;
         _loc3_ = 1;
         while(_loc3_ <= _SafeStr_7489.length)
         {
            _loc4_ = _SafeStr_7489[_loc3_ - 1] > _loc1_;
            getFurniPic(_loc3_).visible = !_loc4_;
            getLockIcon(_loc3_).visible = _loc4_;
            getOpenBg(_loc3_).visible = !_loc4_;
            getLockedBg(_loc3_).visible = _loc4_;
            getClickRegion(_loc3_).visible = !_loc4_;
            if(_loc4_ && _loc2_ == -1)
            {
               _loc2_ = _SafeStr_7489[_loc3_ - 1] - _loc1_;
            }
            _loc3_++;
         }
         _window.findChildByName("teaser_info").visible = _loc2_ != -1;
         _questEngine.localization.registerParameter("quests.seasonalcalendar.rareteaser.info","days","" + _loc2_);
      }
      
      private function onFirstSlot(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         onSlot(param1,0);
      }
      
      private function onSecondSlot(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         onSlot(param1,1);
      }
      
      private function onThirdSlot(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         onSlot(param1,2);
      }
      
      private function onSlot(param1:_SafeCls_1884, param2:int) : void
      {
         if(param1.type == "WME_CLICK" && _pages[param2] != null)
         {
            _questEngine.catalog.openCatalogPage(_pages[param2]);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_7489 = "_-fb"
 * @identifier _SafeStr_8893 = "_-j1j"
 */
