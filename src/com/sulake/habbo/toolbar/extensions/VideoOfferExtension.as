package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_2176._SafeCls_2175;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.IVideoOfferLauncher;
   import com.sulake.habbo.catalog.enum.VideoOfferTypeEnum;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class VideoOfferExtension implements IVideoOfferLauncher
   {
      
      private static const _SafeStr_10818:String = "video_offer";
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private static const CLOSE_COLOR_NORMAL:uint = 6710886;
      
      private static const CLOSE_COLOR_OVER:uint = 13421772;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_5412:IRegionWindow;
      
      private var _SafeStr_4987:IIconWindow;
      
      private var _SafeStr_8747:Boolean = false;
      
      public function VideoOfferExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _SafeStr_4550;
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_toolbar.inventory.clubIsExpiring && !_SafeStr_4550 && isClubExtensionEnabled())
         {
            _toolbar.extensionView.detachExtension("video_offer");
            destroyWindow();
            return;
         }
         if(!_SafeStr_8747 && !_SafeStr_4550)
         {
            _toolbar.catalog.videoOffers.load(this);
         }
      }
      
      private function isClubExtensionEnabled() : Boolean
      {
         return _toolbar.inventory.clubLevel == 2 && _toolbar.getBoolean("club.membership.extend.vip.promotion.enabled");
      }
      
      public function offersAvailable(param1:int) : void
      {
         if(_toolbar == null)
         {
            return;
         }
         if(param1 <= 0 || _SafeStr_8747 || _toolbar.inventory.clubIsExpiring && isClubExtensionEnabled())
         {
            if(_SafeStr_4550)
            {
               destroyWindow();
            }
            return;
         }
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = createWindow();
         }
      }
      
      private function createWindow() : _SafeCls_1828
      {
         var _loc2_:String = null;
         var _loc6_:ITextWindow = null;
         var _loc7_:ITextWindow = null;
         var _loc4_:BitmapDataAsset = null;
         var _loc5_:BitmapData = null;
         var _loc8_:_SafeCls_2133 = null;
         var _loc1_:_SafeCls_1828 = null;
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("video_offer_promotion_xml") as XmlAsset;
         if(_loc3_)
         {
            _loc1_ = _toolbar.windowManager.buildFromXML(_loc3_.content as XML,1) as _SafeCls_1828;
            if(_loc1_)
            {
               _loc2_ = _toolbar.localization.getLocalization("supersaverads.video.promo.offer","Watch a video and earn a credit!");
               _loc6_ = _loc1_.findChildByName("promo_text") as ITextWindow;
               _loc7_ = _loc1_.findChildByName("promo_text_shadow") as ITextWindow;
               if(_loc6_)
               {
                  _loc6_.text = _loc2_;
               }
               if(_loc7_)
               {
                  _loc7_.text = _loc2_;
               }
               _loc4_ = _toolbar.assets.getAssetByName("offer_icon_png") as BitmapDataAsset;
               if(_loc4_ != null)
               {
                  _loc5_ = _loc4_.content as BitmapData;
                  _loc8_ = _loc1_.findChildByName("promo_icon") as _SafeCls_2133;
                  if(_loc5_ != null && _loc8_ != null)
                  {
                     _loc8_.bitmap = new BitmapData(_loc8_.width,_loc8_.height,true,0);
                     _loc8_.bitmap.copyPixels(_loc5_,_loc5_.rect,new Point(0,0));
                  }
               }
               _SafeStr_5412 = _loc1_.findChildByName("text_region") as IRegionWindow;
               if(_SafeStr_5412)
               {
                  _SafeStr_5412.addEventListener("WME_CLICK",onTextRegionClicked);
                  _SafeStr_5412.addEventListener("WME_OVER",onTextRegionMouseOver);
                  _SafeStr_5412.addEventListener("WME_OUT",onTextRegionMouseOut);
               }
               _SafeStr_4987 = _loc1_.findChildByName("promo_close_icon") as IIconWindow;
               if(_SafeStr_4987)
               {
                  _SafeStr_4987.addEventListener("WME_CLICK",onCloseClicked);
                  _SafeStr_4987.addEventListener("WME_OVER",onCloseMouseOver);
                  _SafeStr_4987.addEventListener("WME_OUT",onCloseMouseOut);
               }
               _toolbar.extensionView.attachExtension("video_offer",_loc1_,10);
            }
         }
         return _loc1_;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_4550)
         {
            if(_SafeStr_5412)
            {
               _SafeStr_5412.removeEventListener("WME_CLICK",onTextRegionClicked);
               _SafeStr_5412.removeEventListener("WME_OVER",onTextRegionMouseOver);
               _SafeStr_5412.removeEventListener("WME_OUT",onTextRegionMouseOut);
               _SafeStr_5412 = null;
            }
            if(_SafeStr_4987)
            {
               _SafeStr_4987.removeEventListener("WME_CLICK",onCloseClicked);
               _SafeStr_4987.removeEventListener("WME_OVER",onCloseMouseOver);
               _SafeStr_4987.removeEventListener("WME_OUT",onCloseMouseOut);
               _SafeStr_4987 = null;
            }
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function dispose() : void
      {
         if(_toolbar == null)
         {
            return;
         }
         _toolbar.extensionView.detachExtension("video_offer");
         destroyWindow();
         _toolbar = null;
      }
      
      private function onCloseClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_8747 = true;
         destroyWindow();
         _toolbar.connection.send(new _SafeCls_2175("SuperSaverAds","client_action","supersaverads.video.promo.close_clicked"));
      }
      
      private function onCloseMouseOver(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4987)
         {
            _SafeStr_4987.color = 13421772;
         }
      }
      
      private function onCloseMouseOut(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4987)
         {
            _SafeStr_4987.color = 6710886;
         }
      }
      
      private function onTextRegionClicked(param1:WindowMouseEvent) : void
      {
         if(!_toolbar.catalog.videoOffers.launch(VideoOfferTypeEnum.CREDIT))
         {
            destroyWindow();
         }
      }
      
      private function onTextRegionMouseOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = null;
         if(_SafeStr_4550)
         {
            _loc2_ = _SafeStr_4550.findChildByName("promo_text") as ITextWindow;
            _loc2_.textColor = 12247545;
         }
      }
      
      private function onTextRegionMouseOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = null;
         if(_SafeStr_4550)
         {
            _loc2_ = _SafeStr_4550.findChildByName("promo_text") as ITextWindow;
            _loc2_.textColor = 16777215;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4987 = "_-s13"
 * @identifier _SafeStr_5412 = "_-b1d"
 * @identifier _SafeStr_8747 = "_-i1t"
 * @identifier _SafeStr_10818 = "_-bo"
 */
