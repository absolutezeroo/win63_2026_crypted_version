package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_1749._SafeCls_2983;
   import _SafePkg_2176._SafeCls_2175;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class ClubDiscountPromoExtension
   {
      
      private static const _SafeStr_10818:String = "club_promo";
      
      private static const ICON_STYLE_VIP:int = 14;
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4657:_SafeCls_2133;
      
      private var _SafeStr_5592:Timer;
      
      private var _SafeStr_7214:int = 0;
      
      private var _animBlockMoveAmount:int;
      
      private var _SafeStr_5872:Timer;
      
      private var _SafeStr_6464:BitmapData;
      
      private var _SafeStr_5756:Timer;
      
      public function ClubDiscountPromoExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
      }
      
      private function createWindow() : _SafeCls_1828
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:IRegionWindow = null;
         var _loc1_:_SafeCls_1828 = null;
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("club_discount_promotion_xml") as XmlAsset;
         if(_loc3_)
         {
            _loc1_ = _toolbar.windowManager.buildFromXML(_loc3_.content as XML,1) as _SafeCls_1828;
            if(_loc1_)
            {
               _SafeStr_4657 = _loc1_.findChildByName("flashing_animation") as _SafeCls_2133;
               if(_SafeStr_4657)
               {
                  _loc4_ = _toolbar.assets.getAssetByName("extend_hilite_png") as _SafeCls_1742;
                  if(_loc4_)
                  {
                     _SafeStr_6464 = _loc4_.content as BitmapData;
                     if(_SafeStr_6464)
                     {
                        _SafeStr_4657.bitmap = _SafeStr_6464.clone();
                     }
                  }
                  _SafeStr_4657.visible = false;
               }
               _loc2_ = _loc1_.findChildByName("text_region") as IRegionWindow;
               if(_loc2_)
               {
                  _loc2_.addEventListener("WME_CLICK",onTextRegionClicked);
                  _loc2_.addEventListener("WME_OVER",onTextRegionMouseOver);
                  _loc2_.addEventListener("WME_OUT",onTextRegionMouseOut);
               }
               assignState();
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
            _SafeStr_4657 = null;
         }
         animate(false);
         destroyExpirationTimer();
      }
      
      public function dispose() : void
      {
         if(_disposed || !_toolbar)
         {
            return;
         }
         if(_toolbar.extensionView)
         {
            _toolbar.extensionView.detachExtension("club_promo");
         }
         clearAnimation();
         destroyWindow();
         _toolbar = null;
         _disposed = true;
      }
      
      private function onTextRegionClicked(param1:WindowMouseEvent) : void
      {
         if(_toolbar.inventory.clubLevel == 2)
         {
            _toolbar.connection.send(new _SafeCls_2175("DiscountPromo","discount","client.club.extend.discount.clicked"));
            _toolbar.connection.send(new _SafeCls_2983());
         }
      }
      
      private function assignState() : void
      {
         switch(_toolbar.inventory.clubLevel)
         {
            case 0:
               setText("${discount.bar.no.club.promo}");
               setClubIcon(14);
               break;
            case 2:
               setText("${discount.bar.vip.expiring}");
               setClubIcon(14);
         }
         animate(true);
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_toolbar.inventory.clubIsExpiring && !_SafeStr_4550 && isExtensionEnabled())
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
            _toolbar.extensionView.attachExtension("club_promo",_SafeStr_4550,10);
         }
         else
         {
            _toolbar.extensionView.detachExtension("club_promo");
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
         if(_toolbar.inventory.clubLevel == 2 && _toolbar.getBoolean("club.membership.extend.vip.promotion.enabled"))
         {
            return true;
         }
         return false;
      }
      
      private function setText(param1:String) : void
      {
         var _loc2_:ITextWindow = null;
         var _loc3_:ITextWindow = null;
         if(_SafeStr_4550)
         {
            _loc2_ = _SafeStr_4550.findChildByName("promo_text") as ITextWindow;
            _loc3_ = _SafeStr_4550.findChildByName("promo_text_shadow") as ITextWindow;
            if(_loc2_)
            {
               _loc2_.text = param1;
            }
            if(_loc3_)
            {
               _loc3_.text = param1;
            }
         }
      }
      
      private function animate(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeCls_51.log("Animate window");
            if(_SafeStr_5872)
            {
               _SafeStr_5872.stop();
            }
            _SafeStr_5872 = new Timer(15000);
            _SafeStr_5872.addEventListener("timer",onTriggerTimer);
            _SafeStr_5872.start();
         }
         else
         {
            if(_SafeStr_5872)
            {
               _SafeStr_5872.stop();
               _SafeStr_5872 = null;
            }
            clearAnimation();
         }
      }
      
      private function clearAnimation() : void
      {
         if(_SafeStr_4657)
         {
            _SafeStr_4657.visible = false;
            _SafeStr_4657.bitmap = null;
            _SafeStr_4657 = null;
            _SafeStr_4550.invalidate();
            if(_SafeStr_5592)
            {
               _SafeStr_5592.stop();
               _SafeStr_5592 = null;
            }
         }
      }
      
      private function onTriggerTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_4657)
         {
            if(_SafeStr_4657.context)
            {
               _SafeStr_4657.visible = true;
               resetAnimationVariables();
               startAnimationTimer();
            }
         }
      }
      
      private function resetAnimationVariables() : void
      {
         _SafeStr_4657.x = 3;
         _SafeStr_4657.y = 3;
         _SafeStr_4657.bitmap = _SafeStr_6464.clone();
         _SafeStr_4657.height = _SafeStr_4550.height - 6;
         _SafeStr_4657.width = _SafeStr_4657.bitmap.width;
         _SafeStr_4657.invalidate();
         _animBlockMoveAmount = _SafeStr_4550.width - 7 - _SafeStr_4657.bitmap.width;
         _SafeStr_7214 = 0;
      }
      
      private function startAnimationTimer() : void
      {
         _SafeStr_5592 = new Timer(25,26);
         _SafeStr_5592.addEventListener("timer",onAnimationTimer);
         _SafeStr_5592.addEventListener("timerComplete",onAnimationTimerComplete);
         _SafeStr_5592.start();
      }
      
      private function onAnimationTimer(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:BitmapData = null;
         if(_SafeStr_4657)
         {
            _SafeStr_4657.x = 3 + _SafeStr_7214 / 20 * _animBlockMoveAmount;
            if(_SafeStr_4657.x > _animBlockMoveAmount)
            {
               _loc2_ = _SafeStr_4550.width - 4 - _SafeStr_4657.x;
               _loc3_ = new BitmapData(_loc2_,_SafeStr_6464.height);
               _loc3_.copyPixels(_SafeStr_6464,new Rectangle(0,0,_loc2_,_SafeStr_6464.height),new Point(0,0));
               _SafeStr_4657.bitmap = _loc3_;
               _SafeStr_4657.width = _loc2_;
            }
            _SafeStr_4657.invalidate();
            _SafeStr_7214 = _SafeStr_7214 + 1;
         }
      }
      
      private function onAnimationTimerComplete(param1:TimerEvent) : void
      {
         clearAnimation();
      }
      
      private function setClubIcon(param1:int) : void
      {
         var _loc2_:IIconWindow = null;
         if(_SafeStr_4550)
         {
            _loc2_ = _SafeStr_4550.findChildByName("club_icon") as IIconWindow;
            if(_loc2_)
            {
               _loc2_.style = param1;
               _loc2_.invalidate();
            }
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
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2983 = "_-T4"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4657 = "_-va"
 * @identifier _SafeStr_5592 = "_-qC"
 * @identifier _SafeStr_5756 = "_-G2x"
 * @identifier _SafeStr_5872 = "_-kc"
 * @identifier _SafeStr_6464 = "_-W10"
 * @identifier _SafeStr_7214 = "_-WV"
 * @identifier _SafeStr_10818 = "_-bo"
 */
