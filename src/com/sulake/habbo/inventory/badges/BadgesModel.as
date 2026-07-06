package com.sulake.habbo.inventory.badges
{
   import _SafePkg_2020._SafeCls_3080;
   import _SafePkg_2020._SafeCls_2849;
   import _SafePkg_2931._SafeCls_3762;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.enum._SafeCls_3609;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.Event;
   
   public class BadgesModel implements IInventoryModel
   {
      
      public static const BADGES_ALL:int = -1;
      
      public static const BADGES_INACTIVE:int = 0;
      
      public static const BADGES_ACTIVE:int = 1;
      
      private var _SafeStr_4593:HabboInventory;
      
      private var _SafeStr_4550:BadgesView;
      
      private var _badges:Vector.<Badge>;
      
      private var _SafeStr_5218:Vector.<Badge>;
      
      private var _SafeStr_5036:_SafeCls_481;
      
      private var _SafeStr_5443:Array;
      
      private var _hasCommonBadgeRarityGroup:Boolean = false;
      
      private var _assets:_SafeCls_76;
      
      private var _communication:_SafeCls_73;
      
      private var _windowManager:_SafeCls_63;
      
      private var _disposed:Boolean = false;
      
      private const MAX_ACTIVE_BADGE_COUNT:int = 5;
      
      public function BadgesModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _badges = new Vector.<Badge>(0);
         _SafeStr_5218 = new Vector.<Badge>(0);
         _SafeStr_5443 = [];
         _hasCommonBadgeRarityGroup = false;
         _assets = param4;
         _communication = param3;
         _SafeStr_4550 = new BadgesView(this,param2,param4);
         _SafeStr_5036 = new _SafeCls_481();
         initBadgeWindowAsset();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function initBadgeWindowAsset() : void
      {
         var _loc2_:_SafeCls_1742 = _assets.getAssetByName("inventory_thumb_xml");
         var _loc1_:XmlAsset = XmlAsset(_loc2_);
         if(Badge._SafeStr_7442 == null)
         {
            Badge._SafeStr_7442 = _windowManager.buildFromXML(XML(_loc1_.content)) as _SafeCls_1828;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(Badge._SafeStr_7442 != null)
         {
            Badge._SafeStr_7442.dispose();
            Badge._SafeStr_7442 = null;
         }
         _disposed = true;
         _SafeStr_4593 = null;
         _windowManager = null;
         _badges = null;
         _SafeStr_5218 = null;
         _SafeStr_5443 = null;
         _hasCommonBadgeRarityGroup = false;
         if(_SafeStr_5036)
         {
            _SafeStr_5036.dispose();
            _SafeStr_5036 = null;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _assets = null;
         _communication = null;
      }
      
      public function requestInitialization() : void
      {
         _communication.connection.send(new _SafeCls_2849());
      }
      
      public function getMaxActiveCount() : int
      {
         return 5;
      }
      
      public function updateView() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.updateAll(null);
         }
      }
      
      public function updateActionView() : void
      {
         _SafeStr_4550.updateActionView();
      }
      
      private function startWearingBadge(param1:Badge) : void
      {
         _SafeStr_5218.push(param1);
         param1.isInUse = true;
      }
      
      private function stopWearingBadge(param1:Badge) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_5218.length)
         {
            if(_SafeStr_5218[_loc2_] == param1)
            {
               _SafeStr_5218.splice(_loc2_,1);
               param1.isInUse = false;
               return;
            }
            _loc2_++;
         }
      }
      
      private function resetBadges() : void
      {
         if(_SafeStr_5036)
         {
            _SafeStr_5036.dispose();
            _SafeStr_5036 = null;
         }
         if(_badges != null)
         {
            for each(var _loc1_ in _badges)
            {
               _loc1_.dispose();
            }
            _badges = null;
         }
         if(_SafeStr_5218 != null)
         {
            _SafeStr_5218 = null;
         }
         _SafeStr_5443 = [];
         _hasCommonBadgeRarityGroup = false;
      }
      
      public function initBadges(param1:_SafeCls_481) : void
      {
         var _loc6_:_SafeCls_3762 = null;
         var _loc5_:Boolean = false;
         var _loc4_:String = null;
         var _loc7_:String = null;
         var _loc2_:Badge = null;
         resetBadges();
         _badges = new Vector.<Badge>(0);
         _SafeStr_5218 = new Vector.<Badge>(0);
         _SafeStr_5036 = new _SafeCls_481();
         for each(var _loc3_ in param1.getKeys())
         {
            _loc6_ = param1.getValue(_loc3_) as _SafeCls_3762;
            if(_loc6_ != null)
            {
               if(_loc6_.badgeId > 0)
               {
                  _SafeStr_5036.add(_loc3_,_loc6_.badgeId);
               }
               _loc5_ = _SafeStr_4593.unseenItemTracker.isUnseen(4,_loc6_.badgeId);
               _loc4_ = controller.localization.getBadgeName(_loc3_);
               _loc7_ = controller.localization.getBadgeDesc(_loc3_);
               _loc2_ = new Badge(this,_loc3_,_loc4_,_loc7_,_loc5_,_loc6_.ownerCount,_loc6_.badgeRarityId);
               if(_loc5_)
               {
                  _badges.unshift(_loc2_);
               }
               else
               {
                  _badges.push(_loc2_);
               }
            }
         }
         refreshAvailableRareBadgeRarityIds();
      }
      
      public function updateBadgeData(param1:_SafeCls_3762, param2:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         updateBadge(param1.badgeCode,param2,param1.badgeId,param1.ownerCount,param1.badgeRarityId);
      }
      
      public function updateBadge(param1:String, param2:Boolean, param3:int, param4:int, param5:int) : void
      {
         var _loc9_:Boolean = false;
         var _loc8_:String = null;
         var _loc10_:String = null;
         var _loc6_:Badge = null;
         if(param3 > 0 && !_SafeStr_5036.hasKey(param1))
         {
            _SafeStr_5036.add(param1,param3);
         }
         var _loc7_:Badge = getBadge(param1);
         if(_loc7_ != null)
         {
            _loc7_.updateMetadata(param4,param5);
            if(_loc7_.isInUse != param2)
            {
               if(param2)
               {
                  startWearingBadge(_loc7_);
               }
               else
               {
                  stopWearingBadge(_loc7_);
               }
            }
         }
         else
         {
            _loc9_ = _SafeStr_4593.unseenItemTracker.isUnseen(4,param3);
            _loc8_ = controller.localization.getBadgeName(param1);
            _loc10_ = controller.localization.getBadgeDesc(param1);
            _loc6_ = new Badge(this,param1,_loc8_,_loc10_,_loc9_,param4,param5);
            if(_loc9_)
            {
               _badges.unshift(_loc6_);
            }
            else
            {
               _badges.push(_loc6_);
            }
            if(param2)
            {
               startWearingBadge(_loc6_);
            }
         }
         refreshAvailableRareBadgeRarityIds();
      }
      
      private function getBadge(param1:String) : Badge
      {
         var _loc3_:int = 0;
         var _loc2_:Badge = null;
         _loc3_ = 0;
         while(_loc3_ < _badges.length)
         {
            _loc2_ = _badges[_loc3_];
            if(_loc2_.badgeId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function removeBadge(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Badge = null;
         _loc3_ = 0;
         while(_loc3_ < _badges.length)
         {
            _loc2_ = _badges[_loc3_];
            if(_loc2_.badgeId == param1)
            {
               _badges.splice(_loc3_,1);
               stopWearingBadge(_loc2_);
               refreshAvailableRareBadgeRarityIds();
               updateView();
               return;
            }
            _loc3_++;
         }
      }
      
      public function toggleBadgeWearing(param1:String) : void
      {
         var _loc2_:Badge = getBadge(param1);
         if(_loc2_ != null)
         {
            if(_loc2_.isInUse)
            {
               stopWearingBadge(_loc2_);
            }
            else
            {
               startWearingBadge(_loc2_);
            }
            saveBadgeSelection();
         }
      }
      
      public function saveBadgeSelection() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Badge = null;
         var _loc1_:_SafeCls_3080 = new _SafeCls_3080();
         var _loc3_:Vector.<Badge> = getBadges(1);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            _loc1_.addActivatedBadge(_loc2_.badgeId);
            _loc4_++;
         }
         _communication.connection.send(_loc1_);
      }
      
      public function setBadgeSelected(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Badge = null;
         _loc3_ = 0;
         while(_loc3_ < _badges.length)
         {
            _loc2_ = _badges[_loc3_] as Badge;
            if(_loc2_ != null)
            {
               _loc2_.isSelected = _loc2_.badgeId == param1;
            }
            _loc3_++;
         }
         updateActionView();
      }
      
      public function forceSelection() : void
      {
         var _loc1_:Badge = getSelectedBadge();
         if(_loc1_ != null)
         {
            return;
         }
         var _loc3_:Vector.<Badge> = getBadges(0);
         if(_loc3_ != null && _loc3_.length > 0)
         {
            _loc1_ = _loc3_[0] as Badge;
            setBadgeSelected(_loc1_.badgeId);
            return;
         }
         var _loc2_:Vector.<Badge> = getBadges(1);
         if(_loc2_ != null && _loc2_.length > 0)
         {
            _loc1_ = _loc2_[0] as Badge;
            setBadgeSelected(_loc1_.badgeId);
         }
      }
      
      public function getSelectedBadge(param1:int = -1) : Badge
      {
         var _loc4_:int = 0;
         var _loc3_:Badge = null;
         var _loc2_:Vector.<Badge> = getBadges(param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.isSelected)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getBadges(param1:int = -1) : Vector.<Badge>
      {
         var _loc3_:* = undefined;
         switch(param1 - -1)
         {
            case 0:
               return _badges;
            case 1:
               _loc3_ = new Vector.<Badge>(0);
               for each(var _loc2_ in _badges)
               {
                  if(!_loc2_.isInUse)
                  {
                     _loc3_.push(_loc2_);
                  }
               }
               return _loc3_;
            case 2:
               return _SafeStr_5218;
            default:
               _SafeCls_51.log("Unexpected filter. Returning an empty array to maintain backward compatibility");
               return new Vector.<Badge>(0);
         }
      }
      
      public function getBadgeFromActive(param1:int) : Badge
      {
         return getItemInIndex(param1,1);
      }
      
      public function getBadgeFromInactive(param1:int) : Badge
      {
         return getItemInIndex(param1,0);
      }
      
      public function getItemInIndex(param1:int, param2:int = -1) : Badge
      {
         var _loc3_:Vector.<Badge> = getBadges(param2);
         if(param1 < 0 || param1 >= _loc3_.length)
         {
            return null;
         }
         return _loc3_[param1];
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _SafeStr_4550.getWindowContainer();
      }
      
      public function getAvailableRareBadgeRarityIds() : Array
      {
         return _SafeStr_5443 != null ? _SafeStr_5443.concat() : [];
      }
      
      public function hasCommonBadgeRarityGroup() : Boolean
      {
         return _hasCommonBadgeRarityGroup;
      }
      
      public function isUncommonBadgeRarityEnabled() : Boolean
      {
         return _SafeStr_4593 != null && _SafeStr_4593.getBoolean("badge_rarity.uncommon");
      }
      
      public function isStandaloneBadgeRarity(param1:int) : Boolean
      {
         return _SafeCls_3609.isStandaloneTier(param1,isUncommonBadgeRarityEnabled());
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_4550.isVisible)
         {
            resetUnseenItems();
         }
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "badges" && _SafeStr_4593.isVisible)
         {
            _SafeStr_4593.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_BADGES"));
         }
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_4593;
      }
      
      public function resetUnseenItems() : void
      {
         if(!_SafeStr_4593.isMainViewActive)
         {
            return;
         }
         _SafeStr_4593.unseenItemTracker.resetCategory(4);
         for each(var _loc1_ in _badges)
         {
            _loc1_.isUnseen = false;
         }
         updateView();
         _SafeStr_4593.updateUnseenItemCounts();
      }
      
      public function selectItemById(param1:String) : void
      {
         setBadgeSelected(param1);
      }
      
      public function removeSelections() : void
      {
         for each(var _loc1_ in _badges)
         {
            _loc1_.isSelected = false;
         }
      }
      
      private function refreshAvailableRareBadgeRarityIds() : void
      {
         _SafeStr_5443 = [];
         _hasCommonBadgeRarityGroup = false;
         if(_badges == null)
         {
            return;
         }
         var _loc1_:Array = [];
         for each(var _loc2_ in _badges)
         {
            if(_loc2_ != null)
            {
               if(!isStandaloneBadgeRarity(_loc2_.badgeRarityId))
               {
                  _hasCommonBadgeRarityGroup = true;
               }
               else if(!_loc1_[_loc2_.badgeRarityId])
               {
                  _loc1_[_loc2_.badgeRarityId] = true;
                  _SafeStr_5443.push(_loc2_.badgeRarityId);
               }
            }
         }
         _SafeStr_5443.sort(16);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2849 = "_-Hq"
 * @identifier _SafeCls_3080 = "_-7v"
 * @identifier _SafeCls_3609 = "_-614"
 * @identifier _SafeCls_3762 = "_-32n"
 * @identifier _SafePkg_2020 = "_-G5"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5036 = "_-p1E"
 * @identifier _SafeStr_5218 = "_-710"
 * @identifier _SafeStr_5443 = "_-s1c"
 * @identifier _SafeStr_7442 = "_-J2Z"
 */
