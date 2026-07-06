package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.configuration._SafeCls_482;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.display.DisplayObject;
   import flash.display.Stage;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class HabbiconPopupController implements _SafeCls_47
   {
      
      private static const HABBICON_POPUP_HORIZONTAL_MARGIN:int = 4;
      
      private static const HABBICON_POPUP_VERTICAL_OFFSET:int = 2;
      
      private static const _SafeStr_11677:uint = 7995440;
      
      private var _SafeStr_6016:_SafeCls_1828;
      
      private var _popup:_SafeCls_1728;
      
      private var _SafeStr_7470:IItemListWindow;
      
      private var _SafeStr_8478:_SafeCls_2254;
      
      private var _popupTitle:ITextWindow;
      
      private var _SafeStr_6663:ITextWindow;
      
      private var _SafeStr_6957:_SafeCls_1828;
      
      private var _SafeStr_5347:_SafeCls_2013;
      
      private var _SafeStr_7092:_SafeCls_2254;
      
      private var _SafeStr_7232:ITextWindow;
      
      private var _SafeStr_6836:IIconWindow;
      
      private var _SafeStr_6294:_SafeCls_2013;
      
      private var _SafeStr_5012:HabbiconTileView;
      
      private var _SafeStr_7481:Function;
      
      private var _SafeStr_7061:Function;
      
      private var _onHide:Function;
      
      private var _SafeStr_6981:Function;
      
      private var _SafeStr_5128:_SafeCls_482;
      
      private var _localization:_SafeCls_85;
      
      private var _SafeStr_4901:Stage;
      
      private var _SafeStr_7017:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_9475:int;
      
      public function HabbiconPopupController(param1:_SafeCls_1828, param2:Function, param3:Function, param4:Function, param5:Function, param6:_SafeCls_482, param7:_SafeCls_85)
      {
         super();
         _SafeStr_7481 = param2;
         _SafeStr_7061 = param3;
         _onHide = param4;
         _SafeStr_6981 = param5;
         _SafeStr_5128 = param6;
         _localization = param7;
         _SafeStr_6016 = param1.findChildByName("habbicon_popup_layer") as _SafeCls_1828;
         _popup = param1.findChildByName("habbicon_item_popup");
         _SafeStr_7470 = param1.findChildByName("habbicon_popup_content_list") as IItemListWindow;
         _SafeStr_8478 = param1.findChildByName("habbicon_popup_background") as _SafeCls_2254;
         _popupTitle = param1.findChildByName("habbicon_popup_title") as ITextWindow;
         _SafeStr_6663 = param1.findChildByName("habbicon_popup_description") as ITextWindow;
         _SafeStr_6957 = param1.findChildByName("habbicon_popup_action_row") as _SafeCls_1828;
         _SafeStr_5347 = param1.findChildByName("habbicon_popup_action_button") as _SafeCls_2013;
         _SafeStr_7092 = param1.findChildByName("habbicon_popup_bottom_bar") as _SafeCls_2254;
         _SafeStr_7232 = param1.findChildByName("habbicon_popup_price") as ITextWindow;
         _SafeStr_6836 = param1.findChildByName("habbicon_popup_currency_icon") as IIconWindow;
         _SafeStr_6294 = param1.findChildByName("habbicon_popup_buy_button") as _SafeCls_2013;
         if(_SafeStr_5347)
         {
            _SafeStr_5347.addEventListener("WME_CLICK",onPopupActionClicked);
         }
         if(_SafeStr_6294)
         {
            _SafeStr_6294.addEventListener("WME_CLICK",onPopupBuyClicked);
         }
         hide(false);
      }
      
      public function showForTile(param1:HabbiconTileView) : void
      {
         if(!param1 || !param1.item || !_popup || !_SafeStr_6016)
         {
            return;
         }
         _SafeStr_5012 = param1;
         var _loc2_:String = HabbiconPopupMode.resolve(param1.item);
         configurePopup(param1.item,_loc2_);
         _popup.visible = true;
         arrangePopupLists();
         positionPopup(param1);
         _popup.invalidate();
         _SafeStr_9475 = getTimer() + 75;
      }
      
      public function hide(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = _popup != null && _popup.visible;
         if(_popup)
         {
            _popup.visible = false;
         }
         _SafeStr_5012 = null;
         if(param1 && _loc2_ && _onHide != null)
         {
            _onHide();
         }
      }
      
      public function attachToDesktop(param1:_SafeCls_1829) : void
      {
         if(_SafeStr_7017 || !param1)
         {
            return;
         }
         var _loc2_:DisplayObject = param1.getDisplayObject();
         if(!_loc2_ || !_loc2_.stage)
         {
            return;
         }
         _SafeStr_4901 = _loc2_.stage;
         _SafeStr_4901.addEventListener("mouseDown",onStageMouseDown,false,0,true);
         _SafeStr_4901.addEventListener("mouseWheel",onStageMouseWheel,true,0,true);
         _SafeStr_7017 = true;
      }
      
      public function detachFromStage() : void
      {
         if(_SafeStr_7017 && _SafeStr_4901)
         {
            _SafeStr_4901.removeEventListener("mouseDown",onStageMouseDown);
            _SafeStr_4901.removeEventListener("mouseWheel",onStageMouseWheel,true);
         }
         _SafeStr_7017 = false;
         _SafeStr_4901 = null;
      }
      
      public function get visible() : Boolean
      {
         return _popup != null && _popup.visible;
      }
      
      public function get activeTile() : HabbiconTileView
      {
         return _SafeStr_5012;
      }
      
      private function configurePopup(param1:HabbiconEntryModel, param2:String) : void
      {
         if(!_popup || !_popupTitle || !_SafeStr_5347 || !_SafeStr_6957 || !_SafeStr_7092 || !_SafeStr_6663)
         {
            return;
         }
         _popupTitle.caption = param1 && param1.name && param1.name.length > 0 ? param1.name : "Habbicon";
         var _loc3_:Boolean = param2 == "purchase" || param2 == "info";
         var _loc4_:Boolean = param2 == "purchase";
         var _loc5_:Boolean = !_loc4_ && param2 != "info";
         _SafeStr_6663.visible = _loc3_;
         _SafeStr_7092.visible = _loc4_;
         _SafeStr_6957.visible = _loc5_;
         if(_loc3_)
         {
            _SafeStr_6663.caption = resolveDescription(param1,param2);
         }
         var _loc6_:String = "";
         switch(param2)
         {
            case "claim":
               _loc6_ = localize("habbicon_reward.claim","Claim");
               _SafeStr_5347.color = 106753;
               break;
            case "remove_favorite":
               _loc6_ = localize("habbicon.favourite.remove","Remove from favourites");
               _SafeStr_5347.color = 7995440;
               break;
            case "add_favorite":
               _loc6_ = localize("habbicon.favourite.add","Add to favourites");
               _SafeStr_5347.color = 106753;
               break;
            default:
               if(_SafeStr_7232)
               {
                  _SafeStr_7232.caption = param1 ? formatPrice(param1.priceCredits,param1.priceActivityPoints) : "0";
               }
               if(_SafeStr_6836 && param1 != null)
               {
                  _SafeStr_6836.style = getPriceIconStyle(param1.priceCredits,param1.priceActivityPoints,param1.activityPointType);
                  _SafeStr_6836.fitToSize();
               }
         }
         if(_loc5_)
         {
            _SafeStr_5347.caption = _loc6_;
         }
      }
      
      private function arrangePopupLists() : void
      {
         if(_SafeStr_7470)
         {
            _SafeStr_7470.arrangeListItems();
         }
         var _loc1_:IItemListWindow = _popup as IItemListWindow;
         if(_loc1_)
         {
            _loc1_.arrangeListItems();
         }
      }
      
      private function positionPopup(param1:HabbiconTileView) : void
      {
         if(!param1 || !param1.window || !_popup || !_SafeStr_6016)
         {
            return;
         }
         var _loc6_:Rectangle = new Rectangle();
         param1.window.getGlobalRectangle(_loc6_);
         var _loc7_:Rectangle = new Rectangle();
         _SafeStr_6016.getGlobalRectangle(_loc7_);
         var _loc5_:int = _loc6_.x - _loc7_.x + (_loc6_.width - _popup.width) * 0.5;
         var _loc3_:int = Math.max(4,_SafeStr_6016.width - _popup.width - 4);
         _loc5_ = Math.max(4,Math.min(_loc3_,_loc5_));
         var _loc4_:int = _loc6_.y - _loc7_.y - _popup.height + 2;
         var _loc2_:int = Math.max(0,_SafeStr_6016.height - _popup.height);
         _loc4_ = Math.max(0,Math.min(_loc2_,_loc4_));
         _popup.x = _loc5_;
         _popup.y = _loc4_;
      }
      
      private function onPopupActionClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7481 != null && _SafeStr_5012 && _SafeStr_5012.item)
         {
            _SafeStr_7481(_SafeStr_5012,HabbiconPopupMode.resolve(_SafeStr_5012.item));
         }
      }
      
      private function onPopupBuyClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7061 != null && _SafeStr_5012 && _SafeStr_5012.item)
         {
            _SafeStr_7061(_SafeStr_5012);
         }
      }
      
      private function resolveDescription(param1:HabbiconEntryModel, param2:String) : String
      {
         if(param1 == null)
         {
            return localize("habbicon.popup.desc.not_owned","Not owned");
         }
         if(param2 == "purchase")
         {
            return localize("habbicon.popup.desc.not_owned","Not owned");
         }
         if(param2 == "info" && param1.isReward)
         {
            if(param1.owned || param1.favorite)
            {
               return localize("generic.owned","Owned");
            }
            if(param1.claimable)
            {
               return localize("habbicon_reward.claim","Claim");
            }
            return localize("habbicon.popup.desc.locked","Locked");
         }
         if(param1.owned || param1.favorite)
         {
            return localize("generic.owned","Owned");
         }
         return localize("habbicon.popup.desc.not_owned","Not owned");
      }
      
      private function onStageMouseDown(param1:MouseEvent) : void
      {
         if(!visible)
         {
            return;
         }
         if(getTimer() <= _SafeStr_9475)
         {
            return;
         }
         var _loc2_:Point = new Point(param1.stageX,param1.stageY);
         if(isPointInsideWindow(_popup,_loc2_))
         {
            return;
         }
         if(_SafeStr_6981 != null && _SafeStr_6981(_loc2_))
         {
            return;
         }
         hide();
      }
      
      private function onStageMouseWheel(param1:MouseEvent) : void
      {
         if(visible)
         {
            hide();
         }
      }
      
      private function isPointInsideWindow(param1:_SafeCls_1728, param2:Point) : Boolean
      {
         if(!param1 || !param2)
         {
            return false;
         }
         var _loc3_:Rectangle = new Rectangle();
         param1.getGlobalRectangle(_loc3_);
         return _loc3_.containsPoint(param2);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         hide(false);
         detachFromStage();
         if(_SafeStr_5347)
         {
            _SafeStr_5347.removeEventListener("WME_CLICK",onPopupActionClicked);
         }
         if(_SafeStr_6294)
         {
            _SafeStr_6294.removeEventListener("WME_CLICK",onPopupBuyClicked);
         }
         _SafeStr_6016 = null;
         _popup = null;
         _SafeStr_8478 = null;
         _SafeStr_7470 = null;
         _popupTitle = null;
         _SafeStr_6663 = null;
         _SafeStr_6957 = null;
         _SafeStr_5347 = null;
         _SafeStr_7092 = null;
         _SafeStr_7232 = null;
         _SafeStr_6836 = null;
         _SafeStr_6294 = null;
         _SafeStr_5012 = null;
         _SafeStr_7481 = null;
         _SafeStr_7061 = null;
         _onHide = null;
         _SafeStr_6981 = null;
         _SafeStr_5128 = null;
         _localization = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function formatPrice(param1:int, param2:int) : String
      {
         if(param1 > 0 && param2 > 0)
         {
            return param1 + "c + " + param2;
         }
         if(param1 > 0)
         {
            return param1.toString();
         }
         return Math.max(0,param2).toString();
      }
      
      private function getPriceIconStyle(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = param2 > 0 ? param3 : 7;
         return _SafeCls_1938.getIconStyleFor(_loc4_,_SafeStr_5128,false);
      }
      
      private function localize(param1:String, param2:String) : String
      {
         var _loc3_:String = _localization != null ? _localization.getLocalization(param1,param2) : param2;
         return _loc3_ != null && _loc3_.length > 0 ? _loc3_ : param2;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_482 = "_-d7"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4901 = "_-L1T"
 * @identifier _SafeStr_5012 = "_-81W"
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_5347 = "_-7U"
 * @identifier _SafeStr_6016 = "_-W1H"
 * @identifier _SafeStr_6294 = "_-l1X"
 * @identifier _SafeStr_6663 = "_-n1X"
 * @identifier _SafeStr_6836 = "_-51D"
 * @identifier _SafeStr_6957 = "_-n1a"
 * @identifier _SafeStr_6981 = "_-Y2O"
 * @identifier _SafeStr_7017 = "_-51o"
 * @identifier _SafeStr_7061 = "_-T2c"
 * @identifier _SafeStr_7092 = "_-W2Y"
 * @identifier _SafeStr_7232 = "_-a18"
 * @identifier _SafeStr_7470 = "_-H1r"
 * @identifier _SafeStr_7481 = "_-rK"
 * @identifier _SafeStr_8478 = "_-V1J"
 * @identifier _SafeStr_9475 = "_-o"
 * @identifier _SafeStr_11677 = "_-u6"
 */
