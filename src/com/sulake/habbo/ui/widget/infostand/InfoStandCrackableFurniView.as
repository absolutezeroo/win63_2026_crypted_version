package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.room.object.data._SafeCls_3472;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   
   public class InfoStandCrackableFurniView extends InfoStandFurniView
   {
      
      public function InfoStandCrackableFurniView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function update(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         super.update(param1);
         var _loc2_:_SafeCls_3472 = param1.stuffData as _SafeCls_3472;
         showButton("use",true);
         _SafeStr_4566.visible = true;
         setHitsAndTarget(_loc2_.hits,_loc2_.target);
      }
      
      private function setHitsAndTarget(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4641.getListItemByName("hits_remaining");
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_4549.localizations.registerParameter("infostand.crackable_furni.hits_remaining","hits",String(param1));
         _SafeStr_4549.localizations.registerParameter("infostand.crackable_furni.hits_remaining","target",String(param2));
         _loc3_.visible = true;
         updateWindow();
      }
      
      override protected function createWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc5_:int = 0;
         var _loc4_:XmlAsset = _SafeStr_4549.assets.getAssetByName("crackable_furni_view") as XmlAsset;
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc4_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4558 = _window.getListItemByName("info_border") as _SafeCls_2254;
         _SafeStr_4566 = _window.getListItemByName("button_list") as IItemListWindow;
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
         if(_SafeStr_4566 != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _SafeStr_4566.numListItems)
            {
               _loc2_ = _SafeStr_4566.getListItemAt(_loc5_);
               _loc2_.addEventListener("WME_CLICK",onButtonClicked);
               _loc5_++;
            }
         }
         _SafeStr_4918 = _SafeStr_4558.findChildByTag("catalog");
         if(_SafeStr_4918 != null)
         {
            _SafeStr_4918.addEventListener("WME_CLICK",onCatalogButtonClicked);
         }
         _SafeStr_4904 = _SafeStr_4558.findChildByName("rent_button");
         if(_SafeStr_4904 != null)
         {
            _SafeStr_4904.addEventListener("WME_CLICK",onRentButtonClicked);
         }
         _SafeStr_4906 = _SafeStr_4558.findChildByName("extend_button");
         if(_SafeStr_4906 != null)
         {
            _SafeStr_4906.addEventListener("WME_CLICK",onExtendButtonClicked);
         }
         _SafeStr_4885 = _SafeStr_4558.findChildByName("buyout_button");
         if(_SafeStr_4885 != null)
         {
            _SafeStr_4885.addEventListener("WME_CLICK",onBuyoutButtonClicked);
         }
         var _loc6_:IRegionWindow = _SafeStr_4641.getListItemByName("owner_region") as IRegionWindow;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onOwnerRegion);
            _loc6_.addEventListener("WME_OVER",onOwnerRegion);
            _loc6_.addEventListener("WME_OUT",onOwnerRegion);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_3472 = "_-I2X"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4641 = "_-42t"
 * @identifier _SafeStr_4885 = "_-w1I"
 * @identifier _SafeStr_4904 = "_-J2n"
 * @identifier _SafeStr_4906 = "_-RN"
 * @identifier _SafeStr_4918 = "_-01N"
 */
