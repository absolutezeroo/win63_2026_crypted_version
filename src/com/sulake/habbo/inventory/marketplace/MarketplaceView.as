package com.sulake.habbo.inventory.marketplace
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.catalog.marketplace._SafeCls_2226;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemGridOverlayWidget;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.system.System;
   
   public class MarketplaceView implements _SafeCls_1739
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_4550:_SafeCls_2110;
      
      private var _SafeStr_4570:MarketplaceModel;
      
      private var _roomEngine:IRoomEngine;
      
      private var _localization:_SafeCls_85;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9000:int;
      
      private var _SafeStr_7968:int;
      
      private var _offerAmount:int = 1;
      
      private var _maxOfferAmount:int = 1;
      
      private var _furniName:String;
      
      private var _SafeStr_9588:HabboInventory;
      
      private var _SafeStr_7350:int;
      
      public function MarketplaceView(param1:MarketplaceModel, param2:_SafeCls_63, param3:_SafeCls_76, param4:IRoomEngine, param5:_SafeCls_85, param6:HabboInventory)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_5517 = param3;
         _windowManager = param2;
         _roomEngine = param4;
         _localization = param5;
         _SafeStr_9588 = param6;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_4570 = null;
            _SafeStr_5517 = null;
            _windowManager = null;
            _roomEngine = null;
            _localization = null;
            disposeView();
            _disposed = true;
         }
      }
      
      private function disposeView() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function showBuyTokens(param1:int, param2:int) : void
      {
         if(_localization)
         {
            _localization.registerParameter("inventory.marketplace.buy_tokens.info","price",param1.toString());
            _localization.registerParameter("inventory.marketplace.buy_tokens.info","count",param2.toString());
            _localization.registerParameter("inventory.marketplace.buy_tokens.info","free",(param2 - 1).toString());
            _localization.registerParameter("inventory.marketplace.buy_tokens.buy","price",param1.toString());
         }
         _SafeStr_4550 = createWindow("buy_marketplace_tokens_xml") as _SafeCls_2110;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         _SafeStr_4550.procedure = clickHandler;
         _SafeStr_4550.center();
      }
      
      public function showMakeOffer(param1:FurnitureItem, param2:int) : void
      {
         var _loc8_:_SafeCls_2163 = null;
         var _loc12_:String = null;
         var _loc5_:String = null;
         var _loc7_:_SafeCls_2270 = null;
         var _loc4_:ILimitedItemPreviewOverlayWidget = null;
         var _loc11_:_SafeCls_2270 = null;
         var _loc9_:IRarityItemGridOverlayWidget = null;
         if(!param1 || !_localization || !_roomEngine || !_SafeStr_4570)
         {
            return;
         }
         _maxOfferAmount = Math.max(1,param2);
         _offerAmount = 1;
         _localization.registerParameter("sellinmarketplace.amount","max_amount",_maxOfferAmount.toString());
         _SafeStr_4550 = createWindow("make_marketplace_offer_xml") as _SafeCls_2110;
         if(!_SafeStr_4550)
         {
            return;
         }
         var _loc3_:ITextFieldWindow = _SafeStr_4550.findChildByName("price_input") as ITextFieldWindow;
         if(_loc3_ != null)
         {
            _loc3_.restrict = "0-9";
         }
         var _loc10_:ITextFieldWindow = _SafeStr_4550.findChildByName("amount_input") as ITextFieldWindow;
         if(_loc10_ != null)
         {
            _loc10_.restrict = "0-9";
            _loc10_.text = _offerAmount.toString();
         }
         checkPrice();
         _localization.registerParameter("inventory.marketplace.make_offer.expiration_info_days","days",String(_SafeStr_4570.expirationHours / 24));
         _localization.registerParameter("inventory.marketplace.make_offer.min_price","minprice",_SafeStr_4570.offerMinPrice.toString());
         _localization.registerParameter("inventory.marketplace.make_offer.max_price","maxprice",_SafeStr_4570.offerMaxPrice.toString());
         var _loc6_:Number = 4293848814;
         if(!param1.isWallItem)
         {
            _loc8_ = _roomEngine.getFurnitureImage(param1.type,new Vector3d(90,0,0),64,this,_loc6_,String(param1.extra));
         }
         else
         {
            _loc8_ = _roomEngine.getWallItemImage(param1.type,new Vector3d(90,0,0),64,this,_loc6_,param1.stuffData.getLegacyString());
         }
         if(!_loc8_)
         {
            return;
         }
         _SafeStr_9000 = _loc8_.id;
         setFurniImage(_loc8_.data);
         if(param1.isWallItem)
         {
            _loc12_ = "wallItem.name." + param1.type;
            _loc5_ = "wallItem.desc." + param1.type;
         }
         else
         {
            _loc12_ = "roomItem.name." + param1.type;
            _loc5_ = "roomItem.desc." + param1.type;
         }
         if(param1.category == 6)
         {
            _loc12_ = "poster_" + param1.stuffData.getLegacyString() + "_name";
            _loc5_ = "poster_" + param1.stuffData.getLegacyString() + "_desc";
         }
         _furniName = _localization.getLocalization(_loc12_);
         setText("furni_name","${" + _loc12_ + "}");
         setText("furni_desc","${" + _loc5_ + "}");
         _SafeStr_4550.procedure = clickHandler;
         _SafeStr_4550.center();
         resetPriceStats();
         if(param1.stuffData != null && param1.stuffData.uniqueSerialNumber > 0)
         {
            _loc7_ = _SafeCls_2270(_SafeStr_4550.findChildByName("unique_item_overlay_widget"));
            _loc7_.visible = true;
            _loc4_ = ILimitedItemPreviewOverlayWidget(_loc7_.widget);
            _loc4_.serialNumber = param1.stuffData.uniqueSerialNumber;
            _loc4_.seriesSize = param1.stuffData.uniqueSeriesSize;
         }
         if(param1.stuffData != null && param1.stuffData.rarityLevel >= 0)
         {
            _loc11_ = _SafeCls_2270(_SafeStr_4550.findChildByName("rarity_item_overlay_widget"));
            _loc11_.visible = true;
            _loc9_ = IRarityItemGridOverlayWidget(_loc11_.widget);
            _loc9_.rarityLevel = param1.stuffData.rarityLevel;
         }
         _SafeStr_4570.getItemStats();
      }
      
      private function setFurniImage(param1:BitmapData) : void
      {
         if(param1 == null || _SafeStr_4550 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_2133 = _SafeStr_4550.findChildByName("furni_image") as _SafeCls_2133;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc2_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         var _loc3_:int = (_loc2_.width - param1.width) * 0.5;
         var _loc4_:int = (_loc2_.height - param1.height) * 0.5;
         _loc2_.draw(param1,new Matrix(1,0,0,1,_loc3_,_loc4_));
         _loc5_.bitmap = _loc2_;
      }
      
      private function setText(param1:String, param2:String) : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _SafeStr_4550.findChildByName(param1) as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = param2;
      }
      
      public function showNoCredits(param1:int) : void
      {
         if(_localization)
         {
            _localization.registerParameter("inventory.marketplace.no_credits.info","price",param1.toString());
         }
         _SafeStr_4550 = createWindow("marketplace_no_credits_xml") as _SafeCls_2110;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         _SafeStr_4550.procedure = clickHandler;
         _SafeStr_4550.center();
      }
      
      private function showConfirmation() : void
      {
         var _loc3_:String = null;
         var _loc1_:int = calculateFinalPrice(_SafeStr_7968);
         var _loc2_:String = "inventory.marketplace.confirm_offer.info";
         var _loc4_:int = _loc1_;
         if(_offerAmount > 1)
         {
            _loc2_ = "inventory.marketplace.confirm_offer.info.multiple";
            _loc4_ = _SafeStr_7968;
         }
         if(_offerAmount > 1)
         {
            _loc3_ = _localization.getLocalizationWithParams(_loc2_,_loc2_,"amount",_offerAmount.toString(),"furniname",_furniName,"price",_loc4_.toString(),"total",(_loc1_ * _offerAmount).toString());
         }
         else
         {
            _loc3_ = _localization.getLocalizationWithParams(_loc2_,_loc2_,"furniname",_furniName,"price",_loc4_.toString());
         }
         var _loc5_:String = _localization.getLocalization("inventory.marketplace.confirm_offer.title","inventory.marketplace.confirm_offer.title");
         _windowManager.confirm(_loc5_,_loc3_,0,confirmationCallback);
      }
      
      private function confirmationCallback(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         param1.dispose();
         if(_SafeStr_4570 == null)
         {
            return;
         }
         if(param2.type == "WE_OK")
         {
            _SafeStr_4570.makeOffer(_SafeStr_7968,_offerAmount);
         }
         _SafeStr_4570.releaseItems();
      }
      
      private function createWindow(param1:String) : _SafeCls_1728
      {
         if(_SafeStr_5517 == null || _windowManager == null)
         {
            return null;
         }
         var _loc2_:XmlAsset = _SafeStr_5517.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         return _windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function clickHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:ITextFieldWindow = null;
         var _loc3_:ITextFieldWindow = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "buy_tokens_button":
                  _SafeStr_4570.buyMarketplaceTokens();
                  disposeView();
                  break;
               case "cancel_buy_tokens_button":
               case "cancel_make_offer_button":
               case "cancel_no_credits_button":
               case "header_button_close":
                  _SafeStr_4570.releaseItems();
                  disposeView();
                  break;
               case "make_offer_button":
                  _loc4_ = _SafeStr_4550.findChildByName("price_input") as ITextFieldWindow;
                  if(_loc4_ != null)
                  {
                     _SafeStr_7968 = parseInt(_loc4_.text);
                     _offerAmount = parseOfferAmount();
                     showConfirmation();
                  }
                  disposeView();
                  break;
               case "copy_suggested_price_button":
                  if(_SafeStr_7350 > 0)
                  {
                     _loc3_ = _SafeStr_4550.findChildByName("price_input") as ITextFieldWindow;
                     if(_loc3_ != null)
                     {
                        _loc3_.text = _SafeStr_7350.toString();
                        try
                        {
                           System.setClipboard(_loc3_.text);
                        }
                        catch(error:Error)
                        {
                        }
                        checkPrice();
                     }
                  }
                  break;
               case "get_credits_button":
                  _SafeStr_4570.releaseItems();
                  openCreditsPage();
                  disposeView();
            }
         }
         if(param1.type == "WE_CHANGE")
         {
            if(param2.name == "price_input" || param2.name == "amount_input")
            {
               checkPrice();
            }
         }
      }
      
      private function openCreditsPage() : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_9588.getProperty("web.shop.relativeUrl"));
      }
      
      private function calculateFinalPrice(param1:int) : int
      {
         var _loc2_:int = Math.ceil(Math.round(1000 * (param1 * (_SafeStr_4570.sellingFeePercentage / 100 + 0.5 * param1 / _SafeStr_4570.halfTaxLimit))) / 1000);
         return param1 - _loc2_;
      }
      
      private function checkPrice() : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         var _loc2_:ITextFieldWindow = _SafeStr_4550.findChildByName("price_input") as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = parseInt(_loc2_.text);
         if(_loc3_ > _SafeStr_4570.offerMaxPrice)
         {
            _loc2_.text = _SafeStr_4570.offerMaxPrice.toString();
            _loc3_ = _SafeStr_4570.offerMaxPrice;
         }
         _offerAmount = parseOfferAmount();
         var _loc4_:int = calculateFinalPrice(_loc3_);
         var _loc1_:_SafeCls_2013 = _SafeStr_4550.findChildByName("make_offer_button") as _SafeCls_2013;
         var _loc5_:ITextWindow = _SafeStr_4550.findChildByName("final_price") as ITextWindow;
         if(_loc1_ == null || _loc5_ == null)
         {
            return;
         }
         if(_loc3_ < _SafeStr_4570.offerMinPrice)
         {
            _localization.registerParameter("shop.marketplace.invalid.price","minPrice",_SafeStr_4570.offerMinPrice.toString());
            _localization.registerParameter("shop.marketplace.invalid.price","maxPrice",_SafeStr_4570.offerMaxPrice.toString());
            _loc5_.text = "${shop.marketplace.invalid.price}";
            _loc1_.disable();
         }
         else
         {
            _loc5_.text = _localization.getLocalization("sell.in.marketplace.revenue.label") + ": " + _loc4_;
            _loc1_.enable();
         }
      }
      
      private function parseOfferAmount() : int
      {
         if(_SafeStr_4550 == null)
         {
            return 1;
         }
         var _loc2_:ITextFieldWindow = _SafeStr_4550.findChildByName("amount_input") as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return 1;
         }
         var _loc1_:int = parseInt(_loc2_.text);
         if(_loc1_ < 1)
         {
            _loc1_ = 1;
         }
         else if(_loc1_ > _maxOfferAmount)
         {
            _loc1_ = _maxOfferAmount;
         }
         _loc2_.text = _loc1_.toString();
         return _loc1_;
      }
      
      public function showResult(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 == 1)
         {
            _loc2_ = "${inventory.marketplace.result.title.success}";
         }
         else
         {
            _loc2_ = "${inventory.marketplace.result.title.failure}";
         }
         var _loc3_:String = "${inventory.marketplace.result." + param1 + "}";
         _windowManager.alert(_loc2_,_loc3_,0,closeAlert);
      }
      
      private function closeAlert(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_4570.releaseItems();
         param1.dispose();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_9000 == param1)
         {
            setFurniImage(param2);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function showAlert(param1:String, param2:String) : void
      {
         _windowManager.alert(param1,param2,0,closeAlert);
      }
      
      public function updateItemStats(param1:_SafeCls_2226, param2:int) : void
      {
         if(!_SafeStr_4550 || !_localization || param1 == null)
         {
            return;
         }
         _SafeStr_7350 = param1.suggestedPrice;
         updatePriceStatLine("average_price","inventory.marketplace.make_offer.average_price",param1.averagePrice,param2);
         updatePriceStatLine("lowest_price","inventory.marketplace.make_offer.lowest_price",param1.lowestCurrentPrice);
         updatePriceStatLine("suggested_price","inventory.marketplace.make_offer.suggested_price",param1.suggestedPrice);
         _SafeStr_4550.findChildByName("copy_suggested_price_button").visible = param1.suggestedPrice > 0;
      }
      
      private function resetPriceStats() : void
      {
         _SafeStr_7350 = 0;
         setStatVisibility("average_price",false);
         setStatVisibility("lowest_price",false);
         setStatVisibility("suggested_price",false);
      }
      
      private function updatePriceStatLine(param1:String, param2:String, param3:int, param4:int = -1) : void
      {
         var _loc5_:ITextWindow = _SafeStr_4550.findChildByName(param1) as ITextWindow;
         if(_loc5_ == null || !_localization)
         {
            return;
         }
         if(param3 <= 0)
         {
            _loc5_.visible = false;
            _loc5_.text = "";
            return;
         }
         if(param4 >= 0)
         {
            _localization.registerParameter(param2,"days",param4.toString());
         }
         _localization.registerParameter(param2,"price",param3.toString());
         _loc5_.text = _localization.getLocalization(param2);
         _loc5_.visible = true;
      }
      
      private function setStatVisibility(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4550.findChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2226 = "_-yK"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_7350 = "_-nE"
 * @identifier _SafeStr_7968 = "_-p1m"
 * @identifier _SafeStr_9000 = "_-Q1Q"
 * @identifier _SafeStr_9588 = "_-RQ"
 */
