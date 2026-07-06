package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.geom.Rectangle;
   
   public class InfoStandBotView
   {
      
      private var _SafeStr_4549:InfoStandWidget;
      
      private var _window:IItemListWindow;
      
      private var _SafeStr_4641:IItemListWindow;
      
      private var _SafeStr_4558:_SafeCls_2254;
      
      private var _badgeDetails:_SafeCls_2254;
      
      private const ITEM_SPACER:int = 5;
      
      private const MOTTO_TEXT_OFFSET:int = 3;
      
      private const MAX_MOTTO_HEIGHT:int = 50;
      
      private const MIN_MOTTO_HEIGHT:int = 23;
      
      public function InfoStandBotView(param1:InfoStandWidget, param2:String)
      {
         super();
         _SafeStr_4549 = param1;
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         _window.dispose();
         _window = null;
         disposeBadgeDetails();
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      private function updateWindow() : void
      {
         if(_SafeStr_4641 == null || _SafeStr_4558 == null)
         {
            return;
         }
         _SafeStr_4641.height = _SafeStr_4641.scrollableRegion.height;
         _SafeStr_4558.height = _SafeStr_4641.height + 20;
         _window.width = _SafeStr_4558.width;
         _window.height = _window.scrollableRegion.height;
         _SafeStr_4549.refreshContainer();
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc4_:int = 0;
         _window = _SafeStr_4549.getXmlWindow("bot_view") as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4558 = _window.getListItemByName("info_border") as _SafeCls_2254;
         _SafeStr_4641 = _SafeStr_4558.findChildByName("infostand_element_list") as IItemListWindow;
         if(_SafeStr_4558 != null)
         {
            _SafeStr_4641 = _SafeStr_4558.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_4549.mainContainer.addChild(_window);
         var _loc3_:_SafeCls_1728 = _SafeStr_4558.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc2_ = _SafeStr_4558.findChildByName("badge_" + _loc4_);
            if(_loc2_ != null)
            {
               _loc2_.addEventListener("WME_OVER",showBadgeInfo);
               _loc2_.addEventListener("WME_OUT",hideBadgeInfo);
            }
            _loc4_++;
         }
      }
      
      private function showBadgeInfo(param1:WindowMouseEvent) : void
      {
         var _loc5_:ITextWindow = null;
         if(param1.window == null)
         {
            return;
         }
         var _loc6_:int = int(param1.window.name.replace("badge_",""));
         if(_loc6_ < 0)
         {
            return;
         }
         var _loc2_:Array = _SafeStr_4549.userData.badges;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc6_ >= _loc2_.length)
         {
            return;
         }
         var _loc3_:String = _SafeStr_4549.userData.badges[_loc6_];
         if(_loc3_ == null)
         {
            return;
         }
         createBadgeDetails();
         _loc5_ = _badgeDetails.getChildByName("name") as ITextWindow;
         if(_loc5_ != null)
         {
            _loc5_.text = _SafeStr_4549.localizations.getBadgeName(_loc3_);
         }
         _loc5_ = _badgeDetails.getChildByName("description") as ITextWindow;
         if(_loc5_ != null)
         {
            _loc5_.text = _SafeStr_4549.localizations.getBadgeDesc(_loc3_);
            _badgeDetails.height = _loc5_.text == "" ? 40 : 99;
         }
         var _loc4_:Rectangle = new Rectangle();
         param1.window.getGlobalRectangle(_loc4_);
         _badgeDetails.x = _loc4_.left - _badgeDetails.width;
         _badgeDetails.y = _loc4_.top + (_loc4_.height - _badgeDetails.height) / 2;
      }
      
      private function hideBadgeInfo(param1:WindowMouseEvent) : void
      {
         disposeBadgeDetails();
      }
      
      private function createBadgeDetails() : void
      {
         if(_badgeDetails != null)
         {
            return;
         }
         var _loc1_:XmlAsset = _SafeStr_4549.assets.getAssetByName("badge_details") as XmlAsset;
         if(_loc1_ == null)
         {
            return;
         }
         _badgeDetails = _SafeStr_4549.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_2254;
         if(_badgeDetails == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
      }
      
      private function disposeBadgeDetails() : void
      {
         if(_badgeDetails != null)
         {
            _badgeDetails.dispose();
            _badgeDetails = null;
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.close();
      }
      
      public function setFigure(param1:String) : void
      {
         var _loc2_:_SafeCls_2592 = _SafeCls_2270(_SafeStr_4558.findChildByName("avatar_image")).widget as _SafeCls_2592;
         _loc2_.figure = param1;
      }
      
      public function set name(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("name_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         _loc2_.visible = true;
      }
      
      public function setMotto(param1:String) : void
      {
         var _loc4_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("motto_container") as _SafeCls_1828;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:ITextWindow = _loc4_.findChildByName("motto_text") as ITextWindow;
         var _loc2_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("motto_spacer") as _SafeCls_1828;
         if(_loc3_ == null || _loc2_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            param1 = "";
         }
         _loc3_.text = param1;
         _loc3_.height = Math.min(_loc3_.textHeight + 5,50);
         _loc3_.height = Math.max(_loc3_.height,23);
         _loc4_.height = _loc3_.height + 3;
         updateWindow();
      }
      
      public function set achievementScore(param1:int) : void
      {
         if(!_SafeStr_4549.handler.isActivityDisplayEnabled)
         {
            return;
         }
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("score_value") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = String(param1);
      }
      
      public function set carryItem(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc6_:ITextWindow = _SafeStr_4641.getListItemByName("handitem_txt") as ITextWindow;
         var _loc3_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("handitem_spacer") as _SafeCls_1828;
         if(_loc6_ == null || _loc3_ == null)
         {
            return;
         }
         if(param1 > 0 && param1 < 999999)
         {
            _loc2_ = _SafeStr_4549.localizations.getLocalization("handitem" + param1,"handitem" + param1);
            _SafeStr_4549.localizations.registerParameter("infostand.text.handitem","item",_loc2_);
         }
         _loc6_.height = _loc6_.textHeight + 5;
         var _loc4_:Boolean = Boolean(_loc6_.visible);
         var _loc5_:Boolean = param1 > 0 && param1 < 999999;
         _loc6_.visible = _loc5_;
         _loc3_.visible = _loc5_;
         if(_loc5_ != _loc4_)
         {
            _SafeStr_4641.arrangeListItems();
         }
         updateWindow();
      }
      
      public function setBadge(param1:int, param2:String) : void
      {
         var _loc3_:_SafeCls_2654 = _SafeCls_2270(_SafeStr_4558.findChildByName("badge_" + param1)).widget as _SafeCls_2654;
         _loc3_.badgeId = param2;
      }
      
      public function clearBadges() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_2654 = null;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = _SafeCls_2270(_SafeStr_4558.findChildByName("badge_" + _loc2_)).widget as _SafeCls_2654;
            _loc1_.badgeId = "";
            _loc2_++;
         }
      }
      
      public function update(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         clearBadges();
         updateInfo(param1);
      }
      
      private function updateInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         name = param1.name;
         setMotto(param1.motto);
         achievementScore = param1.achievementScore;
         carryItem = param1.carryItem;
         setFigure(param1.figure);
         updateBadges(param1.badges);
      }
      
      public function updateBadges(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            setBadge(_loc2_,param1[_loc2_]);
            _loc2_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4641 = "_-42t"
 */
