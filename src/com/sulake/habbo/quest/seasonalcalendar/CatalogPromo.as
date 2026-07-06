package com.sulake.habbo.quest.seasonalcalendar
{
   import _SafePkg_1749._SafeCls_3869;
   import _SafePkg_1716._SafeCls_2322;
   import _SafePkg_1716._SafeCls_2311;
   import _SafePkg_1716._SafeCls_2647;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.session.product._SafeCls_80;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CatalogPromo implements _SafeCls_47, _SafeCls_1739, _SafeCls_80
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_4565:MainWindow;
      
      private var _SafeStr_6321:_SafeCls_2311 = null;
      
      private var _offerId:int = -1;
      
      private var _SafeStr_7494:int = -1;
      
      private var _SafeStr_8565:_SafeCls_2647 = null;
      
      private var _SafeStr_6664:IMessageEvent = null;
      
      private var _SafeStr_6698:IMessageEvent = null;
      
      public function CatalogPromo(param1:HabboQuestEngine, param2:MainWindow)
      {
         super();
         _questEngine = param1;
         _SafeStr_4565 = param2;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4568)
         {
            if(_SafeStr_6664)
            {
               _SafeStr_4568.removeMessageEvent(_SafeStr_6664);
               _SafeStr_6664 = null;
            }
            if(_SafeStr_6698)
            {
               _SafeStr_4568.removeMessageEvent(_SafeStr_6698);
               _SafeStr_6698 = null;
            }
            _SafeStr_4568 = null;
         }
         _questEngine = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onActivityPoints(param1:int, param2:int) : void
      {
         if(param1 == getActivityPointType())
         {
            _questEngine.localization.registerParameter("quests.seasonalcalendar.promo.balance","amount","" + param2);
            if(_window != null)
            {
               refresh();
            }
         }
      }
      
      private function getActivityPointType() : int
      {
         var _loc1_:String = _questEngine.configuration.getProperty("seasonalQuestCalendar.currency");
         return isNaN(Number(_loc1_)) ? 0 : int(_loc1_);
      }
      
      public function prepare(param1:_SafeCls_2110) : void
      {
         _window = _SafeCls_1828(param1.findChildByName("catalog_promo_cont"));
         _window.findChildByName("buy_button").disable();
         _window.findChildByName("buy_button").procedure = onBuyButton;
         _SafeStr_4568 = _questEngine.communication.connection;
         if(_SafeStr_4568 != null)
         {
            _SafeStr_6664 = new _SafeCls_2647(onDailyOfferMessage);
            _SafeStr_6698 = new _SafeCls_2322(onCatalogPublished);
            _SafeStr_4568.addMessageEvent(_SafeStr_6664);
            _SafeStr_4568.addMessageEvent(_SafeStr_6698);
            _SafeStr_4568.send(new _SafeCls_3869());
         }
      }
      
      public function refresh() : void
      {
         var _loc5_:String = null;
         var _loc2_:_SafeCls_2163 = null;
         var _loc4_:ITextWindow = ITextWindow(_window.findChildByName("your_balance_txt"));
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_window.findChildByName("currency_icon_cont"));
         _loc1_.x = _loc4_.x + _loc4_.width;
         Util.hideChildren(_loc1_);
         var _loc3_:_SafeCls_1728 = _loc1_.findChildByName("currency_icon_" + getActivityPointType());
         if(_loc3_ != null)
         {
            _loc3_.visible = true;
         }
         if(_SafeStr_6321 != null)
         {
            _loc5_ = null;
            _loc2_ = null;
            if(_SafeStr_6321.productType == "i")
            {
               _loc2_ = _questEngine.roomEngine.getWallItemImage(_SafeStr_6321.furniClassId,new Vector3d(90,0,0),64,this,0,_SafeStr_6321.extraParam);
            }
            else if(_SafeStr_6321.productType == "s")
            {
               _loc2_ = _questEngine.roomEngine.getFurnitureImage(_SafeStr_6321.furniClassId,new Vector3d(90,0,0),64,this);
            }
            if(_loc2_ != null && _loc2_.data != null)
            {
               setPromoFurniImage(_loc2_.data);
            }
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         setPromoFurniImage(param2);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function onBuyButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeCls_51.log("Buy button clicked");
            if(_offerId != -1)
            {
               _questEngine.catalog.openCatalogPageById(_SafeStr_7494,_offerId,"NORMAL");
            }
         }
      }
      
      private function onDailyOfferMessage(param1:_SafeCls_2647) : void
      {
         _window.findChildByName("buy_button").enable();
         var _loc2_:_SafeCls_1908 = _questEngine.sessionDataManager.getProductData(param1.offer.localizationId);
         if(_loc2_ != null)
         {
            ITextWindow(_window.findChildByName("promo_info")).text = _loc2_.name;
            _SafeStr_7494 = param1.pageId;
            _offerId = param1.offer.offerId;
            if(param1.offer.products.length > 0)
            {
               _SafeStr_6321 = _SafeCls_2311(param1.offer.products[0]);
               refresh();
            }
         }
         else if(_SafeStr_8565 == null)
         {
            _SafeStr_8565 = param1;
            _questEngine.sessionDataManager.addProductsReadyEventListener(this);
         }
      }
      
      public function productDataReady() : void
      {
         onDailyOfferMessage(_SafeStr_8565);
      }
      
      private function setPromoFurniImage(param1:BitmapData) : void
      {
         var _loc5_:_SafeCls_2133 = _SafeCls_2133(_window.findChildByName("furni_preview"));
         var _loc2_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         var _loc3_:Rectangle = param1.rect;
         if(_loc3_.width > _loc2_.rect.width)
         {
            _loc3_.x = (_loc3_.width - _loc2_.rect.width) / 2;
            _loc3_.width = _loc2_.rect.width;
         }
         if(_loc3_.height > _loc2_.rect.height)
         {
            _loc3_.y = (_loc3_.height - _loc2_.rect.height) / 2;
            _loc3_.height = _loc2_.rect.height;
         }
         var _loc4_:Point = new Point(0,0);
         if(_loc2_.rect.width > _loc3_.width)
         {
            _loc4_.x = (_loc2_.rect.width - _loc3_.width) / 2;
         }
         if(_loc2_.rect.height > _loc3_.height)
         {
            _loc4_.y = (_loc2_.rect.height - _loc3_.height) / 2;
         }
         _loc2_.copyPixels(param1,_loc3_,_loc4_);
         _loc5_.bitmap = _loc2_;
      }
      
      private function onCatalogPublished(param1:IMessageEvent) : void
      {
         if(_SafeStr_4568 != null)
         {
            _SafeStr_4568.send(new _SafeCls_3869());
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_80 = "_-w1Z"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2311 = "_-9x"
 * @identifier _SafeCls_2322 = "_-92e"
 * @identifier _SafeCls_2647 = "_-r1A"
 * @identifier _SafeCls_3869 = "_-K2i"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_6321 = "_-AL"
 * @identifier _SafeStr_6664 = "_-o1x"
 * @identifier _SafeStr_6698 = "_-h19"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_8565 = "_-Vk"
 */
