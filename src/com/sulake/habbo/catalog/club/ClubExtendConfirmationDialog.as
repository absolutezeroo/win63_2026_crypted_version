package com.sulake.habbo.catalog.club
{
   import _SafePkg_1716._SafeCls_3494;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.net.URLRequest;
   import flash.utils.Timer;
   
   public class ClubExtendConfirmationDialog
   {
      
      private static const CREDIT_IMAGE_COUNT:int = 7;
      
      private static const YOUR_PRICE_ICON_BITMAP_ELEMENT_NAME:String = "your_price_icon_left";
      
      private static const _SafeStr_11638:String = "${image.library.catalogue.url}catalogue/vip_extend_tsr.png";
      
      private static const TEASER_IMAGE_MIME_TYPE:String = "image/png";
      
      private static const ANIMATION_TRIGGER_INTERVAL:int = 2000;
      
      private static const _SafeStr_11234:int = 75;
      
      private static const LINK_COLOR_DEFAULT:uint = 0;
      
      private static const LINK_COLOR_HOVER:uint = 9552639;
      
      private var _SafeStr_4593:ClubExtendController;
      
      private var _SafeStr_4550:_SafeCls_2110;
      
      private var _offer:_SafeCls_3494;
      
      private var _SafeStr_5670:IRegionWindow;
      
      private var _SafeStr_5705:ITextWindow;
      
      private var _SafeStr_5327:_SafeCls_2133;
      
      private var _creditImages:Vector.<BitmapData>;
      
      private var _SafeStr_6011:Timer;
      
      private var _SafeStr_5310:Timer;
      
      private var _animationFrame:int = 0;
      
      private var _SafeStr_6541:int = 0;
      
      private var _disposed:Boolean = false;
      
      private var _localizationKey:String = "catalog.club.extend.";
      
      public function ClubExtendConfirmationDialog(param1:ClubExtendController, param2:_SafeCls_3494)
      {
         super();
         _SafeStr_4593 = param1;
         _offer = param2;
         _creditImages = new Vector.<BitmapData>(7);
      }
      
      public function dispose() : void
      {
         var _loc1_:int = 0;
         if(_disposed)
         {
            return;
         }
         _offer = null;
         _SafeStr_4593 = null;
         clearAnimation();
         if(_SafeStr_5670)
         {
            _SafeStr_5670.removeEventListener("WME_OUT",onMouseOutLaterRegion);
            _SafeStr_5670.removeEventListener("WME_OVER",onMouseOverLaterRegion);
            _SafeStr_5670 = null;
         }
         if(_SafeStr_5705)
         {
            _SafeStr_5705 = null;
         }
         if(_SafeStr_5327)
         {
            _SafeStr_5327 = null;
         }
         if(_creditImages)
         {
            while(_loc1_ < 7)
            {
               _creditImages[_loc1_].dispose();
               _creditImages[_loc1_] = null;
               _loc1_++;
            }
            _creditImages = null;
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _disposed = true;
      }
      
      public function showConfirmation() : void
      {
         var _loc10_:IIconWindow = null;
         var _loc11_:String = null;
         var _loc8_:int = 0;
         var _loc6_:BitmapDataAsset = null;
         var _loc12_:BitmapData = null;
         if(!_offer || !_SafeStr_4593 || _disposed)
         {
            return;
         }
         _SafeStr_4550 = createWindow("club_extend_confirmation") as _SafeCls_2110;
         if(!_SafeStr_4550)
         {
            return;
         }
         _SafeStr_4550.procedure = windowEventHandler;
         _SafeStr_4550.center();
         if(!_offer.vip)
         {
            _localizationKey += "basic.";
            _loc10_ = _SafeStr_4550.findChildByName("club_level_icon") as IIconWindow;
            if(_loc10_)
            {
               _loc10_.style = 17;
               _loc10_.x += 15;
            }
         }
         var _loc3_:_SafeCls_85 = _SafeStr_4593.localization;
         _SafeStr_4550.findChildByName("normal_price_price_left").caption = _offer.originalPrice.toString();
         _SafeStr_4550.findChildByName("normal_price_price_right").caption = _offer.originalActivityPointPrice.toString();
         _SafeStr_4550.findChildByName("you_save_price_left").caption = _offer.discountCreditAmount.toString();
         _SafeStr_4550.findChildByName("you_save_price_right").caption = _offer.discountActivityPointAmount.toString();
         _SafeStr_4550.findChildByName("your_price_price_left").caption = _offer.priceCredits.toString();
         _SafeStr_4550.findChildByName("your_price_price_right").caption = _offer.priceActivityPoints.toString();
         _SafeStr_4550.title.caption = _loc3_.getLocalization(_localizationKey + "confirm.caption");
         _SafeStr_4550.findChildByName("extend_title").caption = _loc3_.getLocalization(_localizationKey + "confirm.title");
         _SafeStr_4550.findChildByName("normal_price_label").caption = _loc3_.getLocalization(_localizationKey + "normal.label");
         _SafeStr_4550.findChildByName("you_save_label").caption = _loc3_.getLocalization(_localizationKey + "save.label");
         _SafeStr_4550.findChildByName("your_price_label").caption = _loc3_.getLocalization(_localizationKey + "price.label");
         _SafeStr_4550.findChildByName("buy_now_button").caption = _loc3_.getLocalization(_localizationKey + "buy.button");
         _SafeStr_4550.findChildByName("maybe_later_link").caption = _loc3_.getLocalization(_localizationKey + "later.link");
         if(_offer.subscriptionDaysLeft > 1)
         {
            _loc3_.registerParameter(_localizationKey + "expiration_days_left","day",_offer.subscriptionDaysLeft.toString());
            _loc3_.registerParameter(_localizationKey + "expiration_days_left","duration",(31 * _offer.months).toString());
            _loc11_ = _loc3_.getLocalization(_localizationKey + "expiration_days_left");
         }
         else
         {
            _loc11_ = _loc3_.getLocalization(_localizationKey + "expires_today");
         }
         _SafeStr_4550.findChildByName("offer_expiration").caption = _loc11_;
         _SafeStr_5670 = _SafeStr_4550.findChildByName("maybe_later_region") as IRegionWindow;
         _SafeStr_5705 = _SafeStr_4550.findChildByName("maybe_later_link") as ITextWindow;
         if(!_SafeStr_5670 || !_SafeStr_5705)
         {
            return;
         }
         _SafeStr_5670.addEventListener("WME_OUT",onMouseOutLaterRegion);
         _SafeStr_5670.addEventListener("WME_OVER",onMouseOverLaterRegion);
         var _loc5_:BitmapData = getBitmapDataFromAsset("icon_credit_0");
         setElementBitmapData("normal_price_icon_left",_loc5_);
         setElementBitmapData("you_save_icon_left",_loc5_);
         setActivityPointIconStyle("normal_price_icon_right");
         setActivityPointIconStyle("you_save_icon_right");
         setActivityPointIconStyle("your_price_icon_right");
         var _loc1_:_SafeCls_2133 = _SafeStr_4550.findChildByName("club_teaser") as _SafeCls_2133;
         _loc1_.x = 1;
         _loc1_.y = _SafeStr_4550.height - 144;
         _loc1_.height = 144;
         _loc1_.width = 133;
         var _loc7_:String = _SafeStr_4593.config.interpolate("${image.library.catalogue.url}catalogue/vip_extend_tsr.png");
         if(_SafeStr_4593.config)
         {
            _loc7_ = _SafeStr_4593.config.updateUrlProtocol(_loc7_);
         }
         loadAssetFromUrl("club_teaser","club_teaser",_loc7_,"image/png",onTeaserLoaded);
         var _loc9_:IItemListWindow = _SafeStr_4550.findChildByName("itemlist_vertical") as IItemListWindow;
         if(!_loc9_)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = _SafeStr_4550.findChildByName("total_amount_line") as _SafeCls_1828;
         if(!_loc4_)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4550.findChildByName("background_container") as _SafeCls_1828;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.height = _loc9_.y + _loc4_.height + _loc4_.y;
         _SafeStr_5327 = _SafeStr_4550.findChildByName("your_price_icon_left") as _SafeCls_2133;
         if(_SafeStr_5327 == null)
         {
            return;
         }
         _loc8_ = 0;
         while(_loc8_ < 7)
         {
            _loc6_ = _SafeStr_4593.assets.getAssetByName("icon_credit_" + _loc8_) as BitmapDataAsset;
            _loc12_ = _loc6_.content as BitmapData;
            _creditImages[_loc8_] = _loc12_.clone();
            _loc8_++;
         }
         startAnimation();
      }
      
      private function setActivityPointIconStyle(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = _SafeStr_4550.findChildByName(param1);
         _loc2_.style = _SafeCls_1938.getIconStyleFor(_offer.originalActivityPointType,_SafeStr_4593.config,true);
      }
      
      private function onMouseOutLaterRegion(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_5705)
         {
            _SafeStr_5705.textColor = 0;
         }
      }
      
      private function onMouseOverLaterRegion(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_5705)
         {
            _SafeStr_5705.textColor = 9552639;
         }
      }
      
      private function startAnimation() : void
      {
         if(_SafeStr_6011)
         {
            clearAnimation();
         }
         setAnimationFrame();
         _SafeStr_6011 = new Timer(2000);
         _SafeStr_6011.addEventListener("timer",onAnimationTrigger);
         _SafeStr_6011.start();
      }
      
      private function clearAnimation() : void
      {
         _animationFrame = 0;
         _SafeStr_6541 = 0;
         if(_SafeStr_5310)
         {
            _SafeStr_5310.stop();
            _SafeStr_5310 = null;
         }
         if(_SafeStr_6011)
         {
            _SafeStr_6011.stop();
            _SafeStr_6011 = null;
         }
      }
      
      private function setAnimationFrame() : void
      {
         if(!_SafeStr_5327)
         {
            return;
         }
         if(_SafeStr_5327.bitmap)
         {
            _SafeStr_5327.bitmap.dispose();
         }
         if(_animationFrame < 7)
         {
            _SafeStr_5327.bitmap = new BitmapData(_SafeStr_5327.width,_SafeStr_5327.height,true,0);
            _SafeStr_5327.bitmap.copyPixels(_creditImages[_animationFrame],_creditImages[_animationFrame].rect,new Point(0,0));
         }
         else
         {
            _SafeCls_51.log("Animation frame " + _animationFrame);
         }
      }
      
      private function startAnimationFrame() : void
      {
         _SafeStr_5310 = new Timer(75,7 - 1);
         _SafeStr_5310.addEventListener("timer",onAnimationFrame);
         _SafeStr_5310.addEventListener("timerComplete",onAnimationFrameComplete);
         _SafeStr_5310.start();
      }
      
      private function onAnimationTrigger(param1:TimerEvent) : void
      {
         startAnimationFrame();
      }
      
      private function onAnimationFrame(param1:TimerEvent) : void
      {
         _animationFrame += 1;
         setAnimationFrame();
      }
      
      private function onAnimationFrameComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_5310)
         {
            _SafeStr_5310.stop();
            _SafeStr_5310 = null;
         }
         _animationFrame = 0;
         setAnimationFrame();
         if(_SafeStr_6541 == 0)
         {
            _SafeStr_6541 = 1;
            startAnimationFrame();
         }
         else
         {
            _SafeStr_6541 = 0;
         }
      }
      
      private function getBitmapDataFromAsset(param1:String) : BitmapData
      {
         var _loc2_:BitmapDataAsset = _SafeStr_4593.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_ != null)
         {
            return _loc2_.content as BitmapData;
         }
         return null;
      }
      
      private function setElementBitmapData(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_2133 = _SafeStr_4550.findChildByName(param1) as _SafeCls_2133;
         if(_loc3_.bitmap != null)
         {
            _loc3_.bitmap.dispose();
         }
         if(param2 != null && _loc3_ != null)
         {
            if(_loc3_.width != param2.width)
            {
               _loc3_.width = param2.width;
            }
            if(_loc3_.height != param2.height)
            {
               _loc3_.height = param2.height;
            }
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
            _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(0,0));
         }
      }
      
      private function loadAssetFromUrl(param1:String, param2:String, param3:String, param4:String, param5:Function) : Boolean
      {
         var _loc8_:BitmapData = getBitmapDataFromAsset(param2);
         if(_loc8_ != null)
         {
            setElementBitmapData(param1,_loc8_);
            return true;
         }
         var _loc6_:URLRequest = new URLRequest(param3);
         var _loc7_:AssetLoaderStruct = _SafeStr_4593.assets.loadAssetFromFile(param2,_loc6_,param4);
         if(!_loc7_)
         {
            return false;
         }
         _loc7_.addEventListener("AssetLoaderEventComplete",param5);
         return true;
      }
      
      private function onTeaserLoaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = null;
         var _loc3_:BitmapData = null;
         if(!_disposed)
         {
            _loc2_ = param1.target as AssetLoaderStruct;
            if(_loc2_ != null)
            {
               _loc3_ = getBitmapDataFromAsset(_loc2_.assetName);
               setElementBitmapData("club_teaser",_loc3_);
            }
         }
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!param1 || !param2 || !_SafeStr_4593 || !_offer || _disposed)
         {
            return;
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "buy_now_button":
               _SafeStr_4593.confirmSelection();
               break;
            case "header_button_close":
            case "maybe_later_region":
               _SafeStr_4593.closeConfirmation();
         }
      }
      
      private function createWindow(param1:String) : _SafeCls_1728
      {
         if(!_SafeStr_4593 || !_SafeStr_4593.assets || !_SafeStr_4593.windowManager || _disposed)
         {
            return null;
         }
         var _loc3_:XmlAsset = _SafeStr_4593.assets.getAssetByName(param1) as XmlAsset;
         if(!_loc3_ || !_loc3_.content)
         {
            return null;
         }
         var _loc2_:XML = _loc3_.content as XML;
         if(!_loc2_)
         {
            return null;
         }
         return _SafeStr_4593.windowManager.buildFromXML(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3494 = "_-Y1s"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5310 = "_-Y1p"
 * @identifier _SafeStr_5327 = "_-Q25"
 * @identifier _SafeStr_5670 = "_-mV"
 * @identifier _SafeStr_5705 = "_-Z1Y"
 * @identifier _SafeStr_6011 = "_-l13"
 * @identifier _SafeStr_6541 = "_-hD"
 * @identifier _SafeStr_11234 = "_-m1E"
 * @identifier _SafeStr_11638 = "_-J12"
 */
