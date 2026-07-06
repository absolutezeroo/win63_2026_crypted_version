package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_1749._SafeCls_2983;
   import _SafePkg_2176._SafeCls_2175;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.IExtensionView;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CitizenshipVipDiscountPromoExtension
   {
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_4550:_SafeCls_2254;
      
      private var _expanded:Boolean = true;
      
      private var _SafeStr_9118:int = 216;
      
      private var _SafeStr_5756:Timer;
      
      public function CitizenshipVipDiscountPromoExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
      }
      
      private function createWindow() : _SafeCls_2254
      {
         var _loc1_:_SafeCls_2254 = null;
         var _loc2_:_SafeCls_1742 = _toolbar.assets.getAssetByName("vip_discount_promotion_v2_xml");
         if(_loc2_)
         {
            _loc1_ = _toolbar.windowManager.buildFromXML(_loc2_.content as XML,1) as _SafeCls_2254;
            if(_loc1_)
            {
               _SafeCls_2013(_loc1_.findChildByName("extend_button").addEventListener("WME_CLICK",onButtonClicked));
               IRegionWindow(_loc1_.findChildByName("minimize_region")).addEventListener("WME_CLICK",onMinMax);
               IRegionWindow(_loc1_.findChildByName("maximize_region")).addEventListener("WME_CLICK",onMinMax);
               _SafeStr_9118 = _loc1_.height;
            }
         }
         return _loc1_;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         destroyExpirationTimer();
      }
      
      private function get extensionView() : IExtensionView
      {
         return _toolbar.extensionView;
      }
      
      public function dispose() : void
      {
         if(_toolbar == null)
         {
            return;
         }
         if(extensionView != null)
         {
            extensionView.detachExtension("club_promo");
         }
         destroyWindow();
         _toolbar = null;
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_toolbar.inventory.clubLevel == 2)
         {
            _toolbar.connection.send(new _SafeCls_2175("DiscountPromo","citizenshipdiscount","client.club.extend.discount.clicked"));
            _toolbar.connection.send(new _SafeCls_2983());
         }
      }
      
      private function assignState() : void
      {
         _SafeStr_4550.findChildByName("content_itemlist").visible = _expanded;
         _SafeStr_4550.findChildByName("promo_img").visible = _expanded;
         _SafeStr_4550.height = _expanded ? _SafeStr_9118 : 33;
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_toolbar.inventory.citizenshipVipIsExpiring && _SafeStr_4550 == null && isExtensionEnabled())
         {
            _SafeStr_4550 = createWindow();
            if(_SafeStr_5756 != null)
            {
               destroyExpirationTimer();
            }
            if(_toolbar.inventory.clubMinutesUntilExpiration < 1440 && _toolbar.inventory.clubMinutesUntilExpiration > 0)
            {
               _SafeStr_5756 = new Timer(_toolbar.inventory.clubMinutesUntilExpiration * 60 * 1000,1);
               _SafeStr_5756.addEventListener("timerComplete",onExtendOfferExpire);
               _SafeStr_5756.start();
            }
            assignState();
            if(!_toolbar.extensionView.hasExtension("vip_quests"))
            {
               _toolbar.extensionView.attachExtension("club_promo",_SafeStr_4550,10);
            }
         }
         else
         {
            _toolbar.extensionView.detachExtension("vip_quests");
            destroyWindow();
         }
      }
      
      private function destroyExpirationTimer() : void
      {
         if(_SafeStr_5756)
         {
            _SafeStr_5756.stop();
            _SafeStr_5756.removeEventListener("timerComplete",onExtendOfferExpire);
            _SafeStr_5756 = null;
         }
      }
      
      private function onExtendOfferExpire(param1:TimerEvent) : void
      {
         _toolbar.extensionView.detachExtension("club_promo");
         destroyWindow();
      }
      
      private function isExtensionEnabled() : Boolean
      {
         return _toolbar.inventory.clubLevel == 2 && _toolbar.getBoolean("club.membership.extend.vip.promotion.enabled");
      }
      
      private function onMinMax(param1:WindowMouseEvent) : void
      {
         _expanded = !_expanded;
         assignState();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2983 = "_-T4"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5756 = "_-G2x"
 * @identifier _SafeStr_9118 = "_-ge"
 */
