package com.sulake.habbo.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1791;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_2865;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3635;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.geom.Point;
   
   public class QuestDetails implements _SafeCls_47
   {
      
      private static const _SafeStr_10638:int = 56;
      
      private static const SPACING:int = 5;
      
      private static const TEXT_HEIGHT_SPACING:int = 5;
      
      private static const _SafeStr_8507:Point = new Point(8,8);
      
      private static const _SafeStr_9914:Array = ["PLACE_ITEM","PLACE_FLOOR","PLACE_WALLPAPER","PET_DRINK","PET_EAT"];
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_7881:Boolean;
      
      private var _SafeStr_4677:_SafeCls_1975;
      
      private var _msecsToRefresh:int;
      
      private var _SafeStr_8592:Boolean = false;
      
      public function QuestDetails(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         _SafeStr_4677 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onQuest(param1:_SafeCls_1975) : void
      {
         if(_SafeStr_7881)
         {
            _SafeStr_7881 = false;
            openDetails(param1);
         }
         else if(_SafeStr_4677 == null)
         {
            close();
         }
      }
      
      public function onQuestCompleted(param1:_SafeCls_1975) : void
      {
         if(_SafeStr_4677 == null || _SafeStr_4677.id == param1.id)
         {
            close();
         }
      }
      
      public function onQuestCancelled(param1:String) : void
      {
         if(_SafeStr_4677 == null || _SafeStr_4677.campaignChainCode == param1)
         {
            close();
         }
      }
      
      public function onRoomExit() : void
      {
         close();
      }
      
      private function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      public function showDetails(param1:_SafeCls_1975) : void
      {
         if(_window && _window.visible && (_SafeStr_4677 != null && param1.id == _SafeStr_4677.id))
         {
            _window.visible = false;
            return;
         }
         openDetails(param1);
      }
      
      public function openDetails(param1:_SafeCls_1975, param2:Boolean = false) : void
      {
         var _loc5_:_SafeCls_1828 = null;
         _SafeStr_4677 = param1;
         if(param1 == null)
         {
            return;
         }
         _SafeStr_8592 = param2;
         if(_window == null)
         {
            _window = _SafeCls_2110(_questEngine.getXmlWindow("QuestDetails"));
            _window.findChildByTag("close").procedure = onDetailsWindowClose;
            _window.center();
            _loc5_ = _questEngine.questController.questsList.createListEntry(onAcceptQuest,onCancelQuest);
            _loc5_.x = _SafeStr_8507.x;
            _loc5_.y = _SafeStr_8507.y;
            _window.content.addChild(_loc5_);
            _window.findChildByName("link_region").procedure = onLinkProc;
         }
         _loc5_ = _SafeCls_1828(_window.findChildByName("entry_container"));
         _questEngine.questController.questsList.refreshEntryDetails(_loc5_,param1);
         var _loc8_:Boolean = _SafeStr_4677.waitPeriodSeconds > 0;
         var _loc3_:_SafeCls_2117 = _SafeCls_2117(_loc5_.findChildByName("hint_txt"));
         var _loc9_:int = getTextHeight(_loc3_);
         if(!_loc8_)
         {
            _loc3_.caption = _questEngine.getQuestHint(param1);
            _loc3_.height = _loc3_.textHeight + 5;
            _loc3_.initializeLinkStyle();
            _loc3_.addEventListener("WE_LINK",onClickHtmlLink);
         }
         _loc3_.visible = !_loc8_;
         var _loc4_:int = getTextHeight(_loc3_) - _loc9_;
         var _loc7_:int = setupLink("link_region",_loc3_.y + _loc3_.height + 5);
         var _loc6_:_SafeCls_1828 = _SafeCls_1828(_loc5_.findChildByName("quest_container"));
         _loc6_.height = _loc6_.height + (_loc4_ + _loc7_);
         _questEngine.questController.questsList.setEntryHeight(_loc5_);
         _window.height = _loc5_.height + 56;
         _window.visible = true;
         _window.activate();
      }
      
      private function onClickHtmlLink(param1:_SafeCls_1884) : void
      {
         var _loc2_:WindowLinkEvent = param1 as WindowLinkEvent;
         if(_loc2_ != null)
         {
            HabboWebTools.openWebPageAndMinimizeClient(_loc2_.link);
         }
      }
      
      private function setupLink(param1:String, param2:int) : int
      {
         var _loc3_:Boolean = hasCatalogLink();
         var _loc8_:Boolean = !_loc3_ && hasNavigatorLink();
         var _loc5_:Boolean = !_loc3_ && !_loc8_ && hasRoomLink();
         var _loc6_:Boolean = _loc3_ || _loc8_ || _loc5_;
         var _loc7_:IRegionWindow = IRegionWindow(_window.findChildByName(param1));
         _loc7_.y = param2;
         var _loc4_:int = 0;
         if(_loc6_ && !_loc7_.visible)
         {
            _loc4_ = 5 + _loc7_.height;
         }
         if(!_loc6_ && Boolean(_loc7_.visible))
         {
            _loc4_ = -5 - _loc7_.height;
         }
         _loc7_.visible = _loc6_;
         _loc7_.findChildByName("link_catalog").visible = _loc3_;
         _loc7_.findChildByName("link_navigator").visible = _loc8_;
         _loc7_.findChildByName("link_room").visible = _loc5_;
         return _loc4_;
      }
      
      private function hasCatalogLink() : Boolean
      {
         return _SafeStr_4677.waitPeriodSeconds < 1 && _SafeStr_9914.indexOf(_SafeStr_4677.type) > -1;
      }
      
      private function hasNavigatorLink() : Boolean
      {
         var _loc2_:Boolean = _questEngine.hasLocalizedValue(_SafeStr_4677.getCampaignLocalizationKey() + ".searchtag");
         var _loc1_:Boolean = _questEngine.hasLocalizedValue(_SafeStr_4677.getCampaignLocalizationKey() + ".searchtag");
         return _SafeStr_4677.waitPeriodSeconds < 1 && (_loc2_ || _loc1_);
      }
      
      private function hasRoomLink() : Boolean
      {
         return _SafeStr_4677.waitPeriodSeconds < 1 && _questEngine.isSeasonalQuest(_SafeStr_4677) && _questEngine.hasQuestRoomsIds();
      }
      
      private function getTextHeight(param1:ITextWindow) : int
      {
         return param1.visible ? param1.height : 0;
      }
      
      private function onDetailsWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _window.visible = false;
         }
      }
      
      public function set openForNextQuest(param1:Boolean) : void
      {
         _SafeStr_7881 = param1;
      }
      
      private function onLinkProc(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(hasCatalogLink())
            {
               _questEngine.openCatalog(_SafeStr_4677);
            }
            else if(hasNavigatorLink())
            {
               _questEngine.openNavigator(_SafeStr_4677);
            }
            else
            {
               _questEngine.goToQuestRooms();
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_window == null || !_window.visible)
         {
            return;
         }
         _msecsToRefresh -= param1;
         if(_msecsToRefresh > 0)
         {
            return;
         }
         _msecsToRefresh = 1000;
         var _loc2_:Boolean = _questEngine.questController.questsList.refreshDelay(_window,_SafeStr_4677);
         if(_loc2_)
         {
            openDetails(_SafeStr_4677,_SafeStr_8592);
         }
      }
      
      private function onAcceptQuest(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_questEngine.currentlyInRoom)
            {
               _questEngine.send(new _SafeCls_2865(_SafeStr_4677.id));
            }
            else
            {
               _questEngine.send(new _SafeCls_1791(_SafeStr_4677.id));
            }
            _window.visible = false;
            _questEngine.questController.seasonalCalendarWindow.close();
            if(_SafeStr_8592 && _questEngine.isSeasonalQuest(_SafeStr_4677))
            {
               _questEngine.goToQuestRooms();
            }
         }
      }
      
      private function onCancelQuest(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_4677 == null)
            {
               return;
            }
            _questEngine.send(new _SafeCls_3635(_SafeStr_4677.id));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1791 = "_-D1u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2865 = "_-OC"
 * @identifier _SafeCls_3635 = "_-y1b"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4677 = "_-a1t"
 * @identifier _SafeStr_7881 = "_-CM"
 * @identifier _SafeStr_8507 = "_-r10"
 * @identifier _SafeStr_8592 = "_-xb"
 * @identifier _SafeStr_9914 = "_-02z"
 * @identifier _SafeStr_10638 = "_-Ig"
 */
