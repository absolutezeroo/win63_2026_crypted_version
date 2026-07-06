package com.sulake.habbo.inventory.badges
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.enum._SafeCls_3609;
   import com.sulake.habbo.groups._SafeCls_2379;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class BadgesView implements IInventoryView
   {
      
      private static const GRID_UPDATE_DELAY_MS:int = 100;
      
      private static const GRID_ITEMS_PER_UPDATE:int = 25;
      
      private static const FILTER_ALL:int = 0;
      
      private static const FILTER_NORMAL_BADGES:int = 1;
      
      private static const FILTER_ACHIEVEMENTS:int = 2;
      
      private static const _SafeStr_10728:int = -1;
      
      private static const _SafeStr_11437:int = -2;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4570:BadgesModel;
      
      private var _SafeStr_7465:IItemGridWindow;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _SafeStr_5211:BadgeGridView;
      
      private var _SafeStr_7803:int = 0;
      
      private var _ignoreBadgeFilterEvents:Boolean = false;
      
      private var _SafeStr_5817:int = -1;
      
      private var _SafeStr_5251:Array = [-1];
      
      private var _ignoreBadgeRarityFilterEvents:Boolean = false;
      
      public function BadgesView(param1:BadgesModel, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super();
         _SafeStr_4570 = param1;
         _windowManager = param2;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_4550 && _SafeStr_4550.parent != null && _SafeStr_4550.visible;
      }
      
      public function isStandaloneBadgeRarity(param1:int) : Boolean
      {
         return _SafeStr_4570 != null && _SafeStr_4570.isStandaloneBadgeRarity(param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _windowManager = null;
         _SafeStr_4570 = null;
         if(_SafeStr_5211 != null)
         {
            _SafeStr_5211.dispose();
            _SafeStr_5211 = null;
         }
         _SafeStr_7465 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            init();
         }
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return null;
         }
         return _SafeStr_4550;
      }
      
      public function updateAll(param1:String) : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         _SafeStr_4570.forceSelection();
         var _loc2_:String = param1 ?? getSearchTerm();
         updateFilterOptions();
         updateListViews(_loc2_);
         updateActionView();
      }
      
      public function updateActionView() : void
      {
         var _loc2_:* = undefined;
         if(!_SafeStr_4755)
         {
            return;
         }
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return;
         }
         var _loc3_:_SafeCls_2013 = _SafeStr_4550.findChildByName("wearBadge_button") as _SafeCls_2013;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc1_:Badge = _SafeStr_4570.getSelectedBadge();
         if(_loc1_ == null)
         {
            _loc3_.caption = "${inventory.badges.wearbadge}";
            _loc3_.disable();
            clearSelectedBadgeDetails();
            setBadgeImageVisible(false);
         }
         else
         {
            if(_loc1_.isInUse)
            {
               _loc3_.caption = "${inventory.badges.clearbadge}";
            }
            else
            {
               _loc3_.caption = "${inventory.badges.wearbadge}";
            }
            updateSelectedBadgeDetails(_loc1_);
            _SafeCls_2654(_SafeCls_2270(_SafeStr_4550.findChildByName("badge_image")).widget).badgeId = _loc1_.badgeId;
            setBadgeImageVisible(true);
            _loc2_ = _SafeStr_4570.getBadges(1);
            if(_loc2_ != null && _loc2_.length >= _SafeStr_4570.getMaxActiveCount() && !_loc1_.isInUse)
            {
               _loc3_.disable();
            }
            else
            {
               _loc3_.enable();
            }
         }
      }
      
      private function clearSelectedBadgeDetails() : void
      {
         setBadgeName(null);
         setTextDetail("badgeDescription",null,false);
         setBadgeRarityDetail(0,false);
         setTextDetail("badgeOwnerCount",null,false);
      }
      
      private function updateSelectedBadgeDetails(param1:Badge) : void
      {
         setBadgeName(param1.badgeName);
         setTextDetail("badgeDescription",param1.badgeDescription,param1.badgeDescription != null && param1.badgeDescription != "");
         setBadgeRarityDetail(param1.badgeRarityId,true);
         setTextDetail("badgeOwnerCount",_SafeStr_4570.controller.localization.getLocalizationWithParams("badge.owner_count","","count",_SafeCls_2379.formatOwnerCount(param1.ownerCount)),_SafeCls_2379.shouldShowOwnerCount(param1.ownerCount));
      }
      
      private function setBadgeImageVisible(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1728 = _SafeStr_4550.findChildByName("badge_image");
         if(_loc2_ != null)
         {
            _loc2_.visible = param1;
         }
      }
      
      private function init() : void
      {
         _SafeStr_4550 = _SafeStr_4570.controller.view.getView("badges");
         _SafeStr_4550.procedure = windowEventProc;
         _SafeStr_4550.visible = false;
         var _loc3_:_SafeCls_1728 = _SafeStr_4550.findChildByName("wearBadge_button");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onWearBadgeClick);
         }
         var _loc1_:IItemGridWindow = _SafeStr_4550.findChildByName("inactive_items") as IItemGridWindow;
         var _loc2_:IItemListWindow = _SafeStr_4550.findChildByName("item_grid_pages") as IItemListWindow;
         _SafeStr_5211 = new BadgeGridView(this,_loc1_,_loc2_);
         _SafeStr_7465 = _SafeStr_4550.findChildByName("active_items") as IItemGridWindow;
         _SafeStr_4550.findChildByName("filter").caption = "";
         _SafeStr_4550.findChildByName("clear_filter_button").visible = false;
         updateFilterOptions();
         _SafeStr_4755 = true;
      }
      
      private function updateListViews(param1:String) : void
      {
         var _loc2_:Badge = null;
         var _loc3_:int = 0;
         if(!_SafeStr_4755)
         {
            return;
         }
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return;
         }
         _SafeStr_7465.removeGridItems();
         _SafeStr_5211.setFilter(_SafeStr_7803,_SafeStr_5817,param1);
         _SafeStr_5211.setItems(_SafeStr_4570.getBadges(0));
         var _loc4_:Vector.<Badge> = _SafeStr_4570.getBadges(1);
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_] as Badge;
            _SafeStr_7465.addGridItem(_loc2_.window);
            _loc3_++;
         }
      }
      
      private function setBadgeName(param1:String) : void
      {
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return;
         }
         var _loc2_:ITextWindow = _SafeStr_4550.findChildByName("badgeName") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            _loc2_.text = "";
         }
         else
         {
            _loc2_.text = "";
            _loc2_.text = param1;
         }
      }
      
      private function setTextDetail(param1:String, param2:String, param3:Boolean, param4:int = -1) : void
      {
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return;
         }
         var _loc5_:ITextWindow = _SafeStr_4550.findChildByName(param1) as ITextWindow;
         if(_loc5_ == null)
         {
            return;
         }
         _loc5_.visible = param3;
         _loc5_.text = "";
         if(!param3)
         {
            return;
         }
         if(param4 >= 0)
         {
            _loc5_.textColor = param4;
         }
         _loc5_.text = param2 ?? "";
      }
      
      private function setBadgeRarityDetail(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return;
         }
         var _loc5_:_SafeCls_2254 = _SafeStr_4550.findChildByName("badgeRarityTag") as _SafeCls_2254;
         var _loc4_:ITextWindow = _SafeStr_4550.findChildByName("badgeRarityBorder") as ITextWindow;
         var _loc3_:ITextWindow = _SafeStr_4550.findChildByName("badgeRarity") as ITextWindow;
         if(_loc5_ == null || _loc4_ == null || _loc3_ == null)
         {
            return;
         }
         _loc5_.visible = param2;
         _loc4_.visible = param2;
         _loc4_.text = "";
         _loc3_.visible = param2;
         _loc3_.text = "";
         if(!param2)
         {
            return;
         }
         _loc3_.textColor = 16777215;
         _loc3_.text = _SafeStr_4570.controller.localization.getLocalizationWithParams("badge.rarity.badge","","rarity",getBadgeRarityText(param1));
         _loc4_.text = _loc3_.text;
         _loc5_.color = _SafeCls_3609.getWhiteBackgroundTagColor(param1,_SafeStr_4570.isUncommonBadgeRarityEnabled());
      }
      
      private function getBadgeRarityText(param1:int) : String
      {
         var _loc2_:String = _SafeCls_3609.getLabelLocalizationKey(param1,_SafeStr_4570.isUncommonBadgeRarityEnabled());
         return _SafeStr_4570.controller.localization.getLocalization(_loc2_,_loc2_);
      }
      
      private function updateFilterOptions() : void
      {
         var _loc2_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc1_:Array = [getBadgeFilterLabel(0),getBadgeFilterLabel(1),getBadgeFilterLabel(2)];
         _ignoreBadgeFilterEvents = true;
         try
         {
            _loc2_.populate(_loc1_);
            _loc2_.selection = _SafeStr_7803;
         }
         finally
         {
            _ignoreBadgeFilterEvents = false;
         }
         updateRarityFilterOptions();
      }
      
      private function updateRarityFilterOptions() : void
      {
         var _loc2_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.rarity") as _SafeCls_2308;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_5251 = getAvailableBadgeRarityFilterIds();
         if(_SafeStr_5251.indexOf(_SafeStr_5817) == -1)
         {
            _SafeStr_5817 = -1;
         }
         if(!isBadgeRarityFilterEnabled())
         {
            _SafeStr_5817 = -1;
         }
         var _loc1_:Array = [];
         for each(var _loc3_ in _SafeStr_5251)
         {
            _loc1_.push(getBadgeRarityFilterLabel(_loc3_));
         }
         _ignoreBadgeRarityFilterEvents = true;
         try
         {
            _loc2_.populate(_loc1_);
            _loc2_.selection = Math.max(0,_SafeStr_5251.indexOf(_SafeStr_5817));
         }
         finally
         {
            _ignoreBadgeRarityFilterEvents = false;
         }
         if(isBadgeRarityFilterEnabled())
         {
            _loc2_.enable();
         }
         else
         {
            _loc2_.disable();
         }
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:WindowKeyboardEvent = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            var _loc6_:String = param2.name;
            if("clear_filter_button" === _loc6_)
            {
               _SafeStr_4550.findChildByName("filter").caption = "";
               param2.visible = false;
               updateAll(null);
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _loc4_ = param1 as WindowKeyboardEvent;
            _loc6_ = param2.name;
            if("filter" === _loc6_)
            {
               _SafeStr_4550.findChildByName("clear_filter_button").visible = param2.caption.length > 0;
               if(_loc4_.keyCode == 27)
               {
                  param2.caption = "";
                  _SafeStr_4550.findChildByName("clear_filter_button").visible = false;
                  updateAll(null);
               }
               else if(_loc4_.keyCode == 13)
               {
                  updateAll(param2.caption);
               }
            }
         }
         else if(param1.type == "WE_SELECTED")
         {
            switch(param2.name)
            {
               case "filter.options":
                  if(!_ignoreBadgeFilterEvents)
                  {
                     _loc5_ = getSelectedBadgeFilter(param2 as _SafeCls_2308);
                     if(_loc5_ != _SafeStr_7803)
                     {
                        _SafeStr_7803 = _loc5_;
                        updateAll(null);
                     }
                  }
                  break;
               case "filter.rarity":
                  if(!_ignoreBadgeRarityFilterEvents)
                  {
                     _loc3_ = getSelectedBadgeRarityFilter(param2 as _SafeCls_2308);
                     if(_loc3_ != _SafeStr_5817)
                     {
                        _SafeStr_5817 = _loc3_;
                        updateAll(null);
                     }
                  }
            }
         }
      }
      
      private function onWearBadgeClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:Badge = _SafeStr_4570.getSelectedBadge();
         if(_loc2_ != null)
         {
            _SafeStr_4570.toggleBadgeWearing(_loc2_.badgeId);
         }
      }
      
      private function getSelectedBadgeFilter(param1:_SafeCls_2308) : int
      {
         if(param1 == null)
         {
            return 0;
         }
         var _loc2_:int = param1.selection;
         if(_loc2_ < 0 || _loc2_ > 2)
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      private function getBadgeFilterLabel(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return _SafeStr_4570.controller.localization.getLocalization("inventory.badges.filter.all");
            case 1:
               return _SafeStr_4570.controller.localization.getLocalization("inventory.badges.filter.normal_badges");
            case 2:
               return _SafeStr_4570.controller.localization.getLocalization("inventory.badges.filter.achievements");
            default:
               return "";
         }
      }
      
      private function getAvailableBadgeRarityFilterIds() : Array
      {
         var _loc1_:Array = _SafeStr_4570.getAvailableRareBadgeRarityIds();
         if(_SafeStr_4570.hasCommonBadgeRarityGroup())
         {
            _loc1_.unshift(-2);
         }
         _loc1_.unshift(-1);
         return _loc1_;
      }
      
      private function getSelectedBadgeRarityFilter(param1:_SafeCls_2308) : int
      {
         if(param1 == null || _SafeStr_5251 == null || _SafeStr_5251.length == 0)
         {
            return -1;
         }
         var _loc2_:int = param1.selection;
         if(_loc2_ < 0 || _loc2_ >= _SafeStr_5251.length)
         {
            _loc2_ = 0;
         }
         return int(_SafeStr_5251[_loc2_]);
      }
      
      private function isBadgeRarityFilterEnabled() : Boolean
      {
         return _SafeStr_5251 != null && _SafeStr_5251.length > 2;
      }
      
      private function getBadgeRarityFilterLabel(param1:int) : String
      {
         if(param1 == -1)
         {
            return _SafeStr_4570.controller.localization.getLocalization("inventory.badges.filter.rarity.all");
         }
         if(param1 == -2)
         {
            return _SafeStr_4570.controller.localization.getLocalization("inventory.badges.filter.rarity.common");
         }
         var _loc2_:String = _SafeCls_3609.getLocalizationKey(param1,_SafeStr_4570.isUncommonBadgeRarityEnabled());
         return _loc2_.length > 0 ? _SafeStr_4570.controller.localization.getLocalization(_loc2_,_loc2_) : "";
      }
      
      private function getSearchTerm() : String
      {
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return "";
         }
         var _loc1_:ITextWindow = _SafeStr_4550.findChildByName("filter") as ITextWindow;
         return _loc1_ != null ? _loc1_.caption : "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2379 = "_-Qd"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3609 = "_-614"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_5211 = "_-L1C"
 * @identifier _SafeStr_5251 = "_-224"
 * @identifier _SafeStr_5817 = "_-cb"
 * @identifier _SafeStr_7465 = "_-Ei"
 * @identifier _SafeStr_7803 = "_-Tn"
 * @identifier _SafeStr_10728 = "_-Ub"
 * @identifier _SafeStr_11437 = "_-D1B"
 */
