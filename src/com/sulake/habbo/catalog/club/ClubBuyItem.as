package com.sulake.habbo.catalog.club
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class ClubBuyItem
   {
      
      private var _offer:ClubBuyOfferData;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4734:_SafeCls_2128;
      
      public function ClubBuyItem(param1:ClubBuyOfferData, param2:_SafeCls_2128)
      {
         var _loc5_:XML = null;
         var _loc3_:ILocalization = null;
         super();
         _offer = param1;
         _SafeStr_4734 = param2;
         if(param1.vip)
         {
            _loc5_ = getAssetXML("club_buy_vip_item");
         }
         else
         {
            _loc5_ = getAssetXML("club_buy_hc_item");
         }
         _window = _SafeStr_4734.viewer.catalog.windowManager.buildFromXML(_loc5_) as _SafeCls_1828;
         var _loc4_:_SafeCls_85 = (param2.viewer.catalog as HabboCatalog).localization;
         _loc4_.registerParameter("catalog.club.item.header","months",String(param1.months));
         _loc3_ = _loc4_.getLocalizationRaw("catalog.club.item.header");
         _window.findChildByName("item_header").caption = _loc3_.value;
         _loc4_.registerParameter("catalog.club.price","price",String(param1.priceCredits));
         _loc3_ = _loc4_.getLocalizationRaw("catalog.club.price");
         _window.findChildByName("item_price").caption = _loc3_.value;
         var _loc6_:_SafeCls_2013 = _window.findChildByName("item_buy") as _SafeCls_2013;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onBuy);
         }
      }
      
      public function dispose() : void
      {
         _window.dispose();
      }
      
      private function onBuy(param1:WindowMouseEvent) : void
      {
         HabboCatalog(_SafeStr_4734.viewer.catalog).showPurchaseConfirmation(_offer,_SafeStr_4734.pageId);
      }
      
      private function getAssetXML(param1:String) : XML
      {
         if(!_SafeStr_4734 || !_SafeStr_4734.viewer || !_SafeStr_4734.viewer.catalog || !_SafeStr_4734.viewer.catalog.assets)
         {
            return null;
         }
         var _loc2_:XmlAsset = _SafeStr_4734.viewer.catalog.assets.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.content as XML;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeStr_4734 = "_-02O"
 */
