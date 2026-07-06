package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_1716._SafeCls_2179;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   
   public class FeaturedItemsCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_6111:IItemListWindow;
      
      private var _SafeStr_5965:_SafeCls_1828;
      
      public function FeaturedItemsCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _catalog = null;
            _SafeStr_6111.dispose();
            _SafeStr_6111 = null;
            _SafeStr_5965.dispose();
            _SafeStr_5965 = null;
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         var _loc2_:int = 0;
         if(!super.init())
         {
            return false;
         }
         _SafeStr_6111 = window.findChildByName("itemlist_featured") as IItemListWindow;
         _SafeStr_5965 = _SafeStr_6111.getListItemByName("featured_item_template") as _SafeCls_1828;
         _SafeStr_6111.removeListItems();
         if(_catalog.frontPageItems == null || _catalog.frontPageItems.length == 0)
         {
            return true;
         }
         var _loc1_:_SafeCls_1828 = _window.findChildByName("firstitem") as _SafeCls_1828;
         populateItem(_catalog.frontPageItems[0],_loc1_);
         _loc2_ = 1;
         while(_loc2_ < Math.min(4,_catalog.frontPageItems.length))
         {
            _SafeStr_6111.addListItem(createItemFromTemplate(_catalog.frontPageItems[_loc2_]));
            _loc2_++;
         }
         return true;
      }
      
      private function createItemFromTemplate(param1:_SafeCls_2179) : _SafeCls_1828
      {
         return populateItem(param1,_SafeStr_5965.clone() as _SafeCls_1828);
      }
      
      private function populateItem(param1:_SafeCls_2179, param2:_SafeCls_1828) : _SafeCls_1828
      {
         var _loc3_:String = null;
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc5_:ITextWindow = param2.findChildByName("item_title") as ITextWindow;
         _loc5_.text = param1.itemName;
         if(param1.itemPromoImage != null && param1.itemPromoImage != "")
         {
            _loc3_ = _catalog.context.configuration.getProperty("image.library.url");
            _loc4_ = param2.findChildByName("item_image") as IStaticBitmapWrapperWindow;
            _loc4_.assetUri = _loc3_ + param1.itemPromoImage;
         }
         var _loc6_:_SafeCls_1728 = param2.getChildByName("event_catcher_region");
         if(_loc6_ != null)
         {
            _loc6_.procedure = eventProc;
         }
         return param2;
      }
      
      private function eventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2179 = null;
         if(param1.type == "WME_DOWN")
         {
            _loc4_ = _SafeStr_6111.getListItemIndex(param2.parent);
            _loc4_ = _loc4_ < 0 ? 0 : _loc4_ + 1;
            _loc3_ = _catalog.frontPageItems[_loc4_];
            switch(_loc3_.type)
            {
               case 0:
                  if(_loc3_.cataloguePageLocation == "room_bundles_mobile")
                  {
                     return _catalog.openCatalogPage("room_bundles","NORMAL");
                  }
                  if(_loc3_.cataloguePageLocation == "mobile_subscriptions")
                  {
                     return _catalog.openCatalogPage("hc_membership","NORMAL");
                  }
                  _catalog.openCatalogPage(_loc3_.cataloguePageLocation,"NORMAL");
                  break;
               case 1:
                  _catalog.openCatalogPageByOfferId(_loc3_.productOfferID,"NORMAL");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2179 = "_-1l"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_5965 = "_-D1V"
 * @identifier _SafeStr_6111 = "_-GH"
 */
