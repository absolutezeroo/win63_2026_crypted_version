package com.sulake.habbo.catalog.purchase
{
   import _SafePkg_2437._SafeCls_2663;
   import _SafePkg_2609._SafeCls_3492;
   import _SafePkg_2609._SafeCls_3533;
   import _SafePkg_2609._SafeCls_2608;
   import _SafePkg_2942._SafeCls_3704;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class RentConfirmationWindow implements _SafeCls_47, _SafeCls_1739
   {
      
      private static const MODE_INFOSTAND:int = 1;
      
      private static const MODE_INVENTORY:int = 2;
      
      private static const MODE_CATALOGUE:int = 3;
      
      private var _disposed:Boolean;
      
      private var _offerMessageEvent:_SafeCls_2663;
      
      private var _window:_SafeCls_1828;
      
      private var _isBuyout:Boolean;
      
      private var _SafeStr_4872:int = -1;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_4620:_SafeCls_2302;
      
      private var _mode:int;
      
      private var _SafeStr_8603:int = -1;
      
      private var _SafeStr_8814:int;
      
      public function RentConfirmationWindow(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
         _offerMessageEvent = new _SafeCls_2663(onFurniRentOrBuyoutOffer);
         _catalog.connection.addMessageEvent(_offerMessageEvent);
      }
      
      private function onFurniRentOrBuyoutOffer(param1:_SafeCls_2663) : void
      {
         var _loc3_:_SafeCls_2163 = null;
         if(_SafeStr_4620 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3704 = param1.getParser();
         if(_SafeStr_4620.fullName != _loc2_.furniTypeName)
         {
            return;
         }
         _isBuyout = _loc2_.buyout;
         if(_catalog.getPurse().credits < _loc2_.priceInCredits)
         {
            _catalog.showNotEnoughCreditsAlert();
            return;
         }
         if(_catalog.getPurse().getActivityPointsForType(_loc2_.activityPointType) < _loc2_.priceInActivityPoints)
         {
            _catalog.showNotEnoughActivityPointsAlert(_loc2_.activityPointType);
            return;
         }
         _window = _catalog.windowManager.buildFromXML(_catalog.assets.getAssetByName("rent_confirmation").content as XML) as _SafeCls_1828;
         if(_loc2_.priceInCredits > 0)
         {
            _window.findChildByName("price_amount").caption = _loc2_.priceInCredits.toString();
            IStaticBitmapWrapperWindow(_window.findChildByName("price_type")).assetUri = "toolbar_credit_icon_0";
         }
         else
         {
            _window.findChildByName("price_amount").caption = _loc2_.priceInActivityPoints.toString();
         }
         if(_isBuyout)
         {
            _window.caption = "${rent.confirmation.title.buyout}";
            _window.findChildByName("rental_description").visible = false;
            _window.findChildByName("ok_button").caption = "${catalog.purchase_confirmation.buy}";
         }
         _window.findChildByName("furni_name").caption = _SafeStr_4620.localizedName;
         IItemListWindow(_window.findChildByName("content_list")).arrangeListItems();
         _window.center();
         _window.procedure = windowProcedure;
         switch(_SafeStr_4620.type)
         {
            case "s":
               _loc3_ = roomEngine.getFurnitureImage(_SafeStr_4620.id,new Vector3d(90,0,0),64,this);
               break;
            case "i":
               _loc3_ = roomEngine.getWallItemImage(_SafeStr_4620.id,new Vector3d(90,0,0),64,this);
         }
         _SafeCls_2133(_window.findChildByName("image")).bitmap = _loc3_.data;
         _SafeStr_4872 = _loc3_.id;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         close();
         if(_offerMessageEvent != null)
         {
            _catalog.connection.removeMessageEvent(_offerMessageEvent);
            _offerMessageEvent = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show(param1:_SafeCls_2302, param2:Boolean, param3:int = -1, param4:int = -1, param5:Boolean = false) : void
      {
         close();
         _SafeStr_4620 = param1;
         _SafeStr_8603 = param3;
         _SafeStr_8814 = param4;
         if(param5)
         {
            _mode = 3;
         }
         else if(_SafeStr_8603 > -1)
         {
            _mode = 1;
         }
         else
         {
            _mode = 2;
         }
         var _loc6_:Boolean = param1.type == "i";
         _catalog.connection.send(new _SafeCls_2608(_loc6_,param1.fullName,param2));
      }
      
      private function get roomEngine() : IRoomEngine
      {
         return _catalog.roomEngine;
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK" || _window == null)
         {
            return;
         }
         switch(param2.name)
         {
            case "cancel_button":
            case "header_button_close":
               close();
               break;
            case "ok_button":
               switch(_mode - 1)
               {
                  case 0:
                     _catalog.connection.send(new _SafeCls_3533(_SafeStr_4620.type == "i",_SafeStr_8603,_isBuyout));
                     break;
                  case 1:
                     _catalog.connection.send(new _SafeCls_3492(_SafeStr_8814,_isBuyout));
                     break;
                  case 2:
                     _catalog.purchaseOffer(_SafeStr_4620.rentOfferId);
               }
               close();
         }
      }
      
      private function close() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_4872 = -1;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_window != null && param1 == _SafeStr_4872)
         {
            _SafeCls_2133(_window.findChildByName("image")).bitmap = param2;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2608 = "_-S2c"
 * @identifier _SafeCls_2663 = "_-j1D"
 * @identifier _SafeCls_3492 = "_-02v"
 * @identifier _SafeCls_3533 = "_-OQ"
 * @identifier _SafeCls_3704 = "_-31I"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4620 = "_-N2o"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8603 = "_-1B"
 * @identifier _SafeStr_8814 = "_-e1d"
 */
