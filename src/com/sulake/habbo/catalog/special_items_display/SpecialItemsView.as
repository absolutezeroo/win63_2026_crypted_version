package com.sulake.habbo.catalog.special_items_display
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.special_items_display.model._SafeCls_2380;
   import com.sulake.habbo.catalog.special_items_display.view.SpecialItemElementView;
   import com.sulake.habbo.catalog.special_items_display.view.SpecialItemPageButtonView;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class SpecialItemsView implements _SafeCls_64, _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const BLEND_BUFFERING:Number = 0.1;
      
      public static const CLAIM_HEIGHT:int = 20;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4593:SpecialItemsController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_7258:IRegionWindow;
      
      private var _SafeStr_6988:_SafeCls_2270;
      
      private var _pages:Vector.<SpecialItemPageButtonView> = new Vector.<SpecialItemPageButtonView>();
      
      private var _SafeStr_4874:SpecialItemPageButtonView;
      
      private var _SafeStr_5687:Vector.<SpecialItemElementView> = new Vector.<SpecialItemElementView>();
      
      private var _latestDisplayKey:String = "";
      
      private var _visitedItems:Vector.<Boolean> = new Vector.<Boolean>();
      
      private var _SafeStr_5930:int = 0;
      
      private var _SafeStr_4818:int;
      
      private var _SafeStr_5118:Boolean;
      
      private var _SafeStr_4712:Number;
      
      private var _SafeStr_5401:Number;
      
      private var _SafeStr_4925:Boolean;
      
      private var _extraCycles:int = 0;
      
      private var _SafeStr_5206:int;
      
      private var _SafeStr_8033:Number = 1;
      
      private var _SafeStr_9482:Number = 1;
      
      public function SpecialItemsView(param1:SpecialItemsController, param2:_SafeCls_63)
      {
         super();
         _windowManager = param2;
         _SafeStr_4593 = param1;
         _window = _windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("special_items_display_xml").content),1) as _SafeCls_2110;
         _SafeStr_7258 = pageList.getListItemAt(0) as IRegionWindow;
         pageList.removeListItems();
         _SafeStr_6988 = itemRotation.removeChildAt(0) as _SafeCls_2270;
         closeButton.addEventListener("WME_CLICK",onClose);
         previousButton.addEventListener("WME_CLICK",onPreviousClick);
         nextButton.addEventListener("WME_CLICK",onNextClick);
         claimButton.addEventListener("WME_CLICK",onClaimClick);
         _SafeStr_4593.registerUpdateReceiver(this,1);
         hide();
      }
      
      private function get localizations() : _SafeCls_85
      {
         return _SafeStr_4593.localizationManager;
      }
      
      public function displayNewData() : void
      {
         if(_SafeStr_4593.key != _latestDisplayKey)
         {
            _window.caption = localizations.getLocalizationWithParams("special_items.title","","set_name",localizations.getLocalization("special_items." + _SafeStr_4593.key + ".title"));
            setTitleText.text = localizations.getLocalization("special_items." + _SafeStr_4593.key + ".header.title");
            setDescText.text = localizations.getLocalization("special_items." + _SafeStr_4593.key + ".header.desc");
            initializePages();
            initializeElements();
            resetVisitedItems();
            resetToFirstElement();
         }
         _latestDisplayKey = _SafeStr_4593.key;
         _window.activate();
         updateClaimState();
      }
      
      public function updateClaimState() : void
      {
         var _loc1_:int = _SafeStr_4593.claimState;
         if(_loc1_ == 0)
         {
            claimSpacer.height = 0;
            claimContainer.visible = false;
         }
         else
         {
            claimSpacer.height = 20;
            claimContainer.visible = true;
            if(_loc1_ == 1 || _loc1_ == 2)
            {
               claimButton.disable();
               claimButton.caption = "${special_items.claim}";
            }
            else if(_loc1_ == 3)
            {
               claimButton.enable();
               claimButton.caption = "${special_items.claim}";
            }
            else if(_loc1_ == 4)
            {
               claimButton.disable();
               claimButton.caption = "${special_items.claimed}";
            }
         }
         reevaluateClaimableState();
      }
      
      private function resetVisitedItems() : void
      {
         _SafeStr_5930 = 0;
         _visitedItems = new Vector.<Boolean>(_SafeStr_4593.items.length,true);
      }
      
      private function clearPages() : void
      {
         pageList.removeListItems();
         for each(var _loc1_ in _pages)
         {
            _loc1_.dispose();
         }
         _SafeStr_4874 = null;
         _pages = new Vector.<SpecialItemPageButtonView>();
      }
      
      private function initializePages() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SpecialItemPageButtonView = null;
         clearPages();
         _loc2_ = 0;
         while(_loc2_ < totalElements)
         {
            _loc1_ = new SpecialItemPageButtonView(this,_loc2_);
            pageList.addListItem(_loc1_.window);
            _pages.push(_loc1_);
            _loc2_ += 1;
         }
         if(_SafeStr_4593.items.length == 0)
         {
            return;
         }
         _SafeStr_4874 = _pages[0];
         _SafeStr_4874.selected = true;
      }
      
      private function clearElements() : void
      {
         for each(var _loc1_ in _SafeStr_5687)
         {
            itemRotation.removeChild(_loc1_.window);
            _loc1_.dispose();
         }
         _SafeStr_5687 = new Vector.<SpecialItemElementView>();
      }
      
      private function initializeElements() : void
      {
         var _loc2_:SpecialItemElementView = null;
         clearElements();
         for each(var _loc1_ in _SafeStr_4593.items)
         {
            _loc2_ = new SpecialItemElementView(this,_loc1_);
            itemRotation.addChild(_loc2_.window);
            _SafeStr_5687.push(_loc2_);
         }
      }
      
      public function resetToFirstElement() : void
      {
         if(_SafeStr_4593.items.length == 0)
         {
            return;
         }
         selectedPage = 0;
         var _loc1_:_SafeCls_2380 = _SafeStr_4593.items[0];
         _SafeStr_5206 = -1;
         setItemPlaque(_loc1_);
         _SafeStr_4818 = 0;
         _SafeStr_5118 = false;
         _SafeStr_4712 = 0;
         _SafeStr_5401 = 0;
         _SafeStr_4925 = false;
         _extraCycles = 0;
         updateRotationAnimation();
         plaqueAndSpotlightBlend = 1;
         markItemVisited(_SafeStr_4818);
      }
      
      public function updateRotationAnimation() : void
      {
         for each(var _loc1_ in _SafeStr_5687)
         {
            _loc1_.updateRotation(_SafeStr_4712);
         }
      }
      
      public function setItemPlaque(param1:_SafeCls_2380) : void
      {
         if(param1.index == _SafeStr_5206)
         {
            return;
         }
         _SafeStr_5206 = param1.index;
         itemTitleText.text = param1.name;
         itemDescText.text = param1.description;
         (productIconWidget.widget as _SafeCls_3194).productInfo = param1;
      }
      
      public function get totalElements() : int
      {
         return _SafeStr_4593.items.length;
      }
      
      private function onNextClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:Boolean = _SafeStr_5118 && !_SafeStr_4925;
         navigateTo((_SafeStr_4818 + 1) % totalElements,true,false);
         _extraCycles = Math.max(0,_extraCycles);
         if(_loc2_ && (_SafeStr_4712 > _SafeStr_4818 - 1 && _SafeStr_4712 < _SafeStr_4818 || _SafeStr_4712 > totalElements - 1 && _SafeStr_4818 == 0))
         {
            _extraCycles += 1;
         }
      }
      
      private function onPreviousClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:Boolean = _SafeStr_5118 && _SafeStr_4925;
         navigateTo((_SafeStr_4818 - 1 + totalElements) % totalElements,true,true);
         _extraCycles = Math.min(0,_extraCycles);
         if(_loc2_ && (_SafeStr_4712 > _SafeStr_4818 && _SafeStr_4712 < _SafeStr_4818 + 1))
         {
            _extraCycles -= 1;
         }
      }
      
      public function navigateTo(param1:int, param2:Boolean = false, param3:Boolean = false) : void
      {
         _SafeStr_4818 = param1;
         selectedPage = param1;
         markItemVisited(param1);
         if(!param2)
         {
            _extraCycles = 0;
            param3 = false;
            if(_SafeStr_4712 > param1)
            {
               param3 = true;
            }
         }
         _SafeStr_4925 = param3;
         if(!_SafeStr_5118)
         {
            _SafeStr_5401 = 0;
            _SafeStr_5118 = true;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc4_:Number = NaN;
         if(!_SafeStr_5118)
         {
            return;
         }
         var _loc2_:int = totalElements;
         var _loc5_:Number = 1000 / param1;
         var _loc7_:Number = _SafeStr_4818 - _SafeStr_4712;
         if(_loc7_ > 0 && _SafeStr_4925)
         {
            _loc7_ -= _loc2_;
         }
         else if(_loc7_ < 0 && !_SafeStr_4925)
         {
            _loc7_ += _loc2_;
         }
         if(!_SafeStr_4925 && _extraCycles > 0 || _SafeStr_4925 && _extraCycles < 0)
         {
            _loc7_ += _extraCycles * _loc2_;
         }
         var _loc3_:Number = Math.abs(_loc7_) * 2;
         var _loc6_:Boolean = _loc3_ > _SafeStr_5401;
         if(_loc6_)
         {
            _loc3_ = _SafeStr_5401 * 0.95 + _loc3_ * 0.05;
         }
         else
         {
            _loc3_ = _SafeStr_5401 * 0.85 + _loc3_ * 0.15;
         }
         _loc3_ = Math.max(0.05,_loc3_);
         var _loc8_:Number = _loc3_ / _loc5_;
         if(_SafeStr_4925)
         {
            _loc8_ *= -1;
         }
         _SafeStr_5401 = _loc3_;
         if(!_SafeStr_4925 && _loc8_ > _loc7_ || _SafeStr_4925 && _loc8_ < _loc7_)
         {
            _SafeStr_5118 = false;
            _SafeStr_4712 = _SafeStr_4818;
            _extraCycles = 0;
         }
         else
         {
            _SafeStr_4712 += _loc8_;
            if(_extraCycles != 0)
            {
               _loc4_ = _loc7_ % _loc2_;
               if(_extraCycles > 0 && !_SafeStr_4925 && _loc8_ > _loc4_)
               {
                  _extraCycles -= 1;
               }
               else if(_extraCycles < 0 && _SafeStr_4925 && _loc8_ < _loc4_)
               {
                  _extraCycles += 1;
               }
            }
            if(_SafeStr_4712 > _loc2_)
            {
               _SafeStr_4712 -= _loc2_;
            }
            else if(_SafeStr_4712 < 0)
            {
               _SafeStr_4712 += _loc2_;
            }
         }
         updatePlaqueAndSpotlight();
         updateRotationAnimation();
      }
      
      private function updatePlaqueAndSpotlight() : void
      {
         var _loc3_:SpecialItemElementView = null;
         var _loc2_:Number = NaN;
         if(!_SafeStr_5118)
         {
            plaqueAndSpotlightBlend = 1;
            setItemPlaque(_SafeStr_5687[_SafeStr_4818].item);
            return;
         }
         var _loc1_:Number = 0;
         if(_SafeStr_5206 != -1)
         {
            _loc3_ = _SafeStr_5687[_SafeStr_5206];
            _loc1_ = _loc3_.focusValue;
         }
         if(_SafeStr_5206 != _SafeStr_4818 && _SafeStr_5206 != -1 && _loc1_ == 0)
         {
            _SafeStr_5206 = -1;
         }
         if(_SafeStr_5206 != _SafeStr_4818 && _extraCycles == 0 && _SafeStr_5401 < Math.min(2,totalElements - 1))
         {
            _loc3_ = _SafeStr_5687[_SafeStr_4818];
            _loc2_ = _loc3_.focusValue;
            if(_loc2_ > _loc1_)
            {
               _loc1_ = _loc2_;
               setItemPlaque(_loc3_.item);
            }
         }
         plaqueAndSpotlightBlend = _loc1_;
      }
      
      public function set plaqueAndSpotlightBlend(param1:Number) : void
      {
         var _loc3_:IScrollbarWindow = null;
         var _loc7_:_SafeCls_1728 = null;
         var _loc5_:_SafeCls_1728 = null;
         var _loc6_:Number = 0.4;
         if(param1 > 0.8)
         {
            _loc6_ = 0.4 + (param1 - 0.8) / 0.2 * 0.6;
         }
         var _loc2_:Boolean = Math.abs(_SafeStr_9482 - _loc6_) > 0.1 || _loc6_ == 0.4 && _SafeStr_9482 != 0.4 || _loc6_ == 1 && _SafeStr_9482 != 1;
         if(_loc2_)
         {
            spotlightBaseImg.blend = _loc6_;
            spotlightImg.blend = _loc6_;
         }
         var _loc4_:Boolean = Math.abs(_SafeStr_8033 - param1) > 0.1 || param1 == 0 && _SafeStr_8033 != 0 || param1 == 1 && _SafeStr_8033 != 1;
         if(_loc4_)
         {
            _SafeStr_8033 = param1;
            itemTitleText.blend = param1;
            itemDescText.blend = param1;
            (productIconWidget.widget as _SafeCls_3194).blend = param1;
            _loc3_ = itemScrollArea.findChildByName("_SCROLLBAR") as IScrollbarWindow;
            _loc7_ = _loc3_.findChildByName("slider_track");
            _loc5_ = _loc7_.findChildByName("slider_bar");
            _loc7_.blend = param1;
            _loc5_.blend = param1;
         }
      }
      
      public function set selectedPage(param1:int) : void
      {
         if(_SafeStr_4874 != null)
         {
            _SafeStr_4874.selected = false;
            _SafeStr_4874 = null;
         }
         if(param1 >= 0 && param1 < _pages.length)
         {
            _SafeStr_4874 = _pages[param1];
            _SafeStr_4874.selected = true;
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function onClaimClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4593.claimState != 3)
         {
            return;
         }
         _SafeStr_4593.makeClaim();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(!isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
               _window.center();
            }
         }
      }
      
      public function isShowing() : Boolean
      {
         return _window.parent != null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         clearPages();
         _SafeStr_4593.removeUpdateReceiver(this);
         _SafeStr_4818 = 0;
         _SafeStr_5118 = false;
         _SafeStr_4712 = 0;
         _SafeStr_5401 = 0;
         _SafeStr_4925 = false;
         _SafeStr_5206 = 0;
         _window.dispose();
         _window = null;
         _SafeStr_7258.dispose();
         _SafeStr_7258 = null;
         _SafeStr_6988.dispose();
         _SafeStr_6988 = null;
         _SafeStr_4593 = null;
         _windowManager = null;
         _pages = null;
         _visitedItems = null;
         _SafeStr_5930 = 0;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get pageTemplate() : IRegionWindow
      {
         return _SafeStr_7258;
      }
      
      public function get productDisplayTemplate() : _SafeCls_2270
      {
         return _SafeStr_6988;
      }
      
      private function markItemVisited(param1:int) : void
      {
         if(_visitedItems == null || param1 < 0 || param1 >= _visitedItems.length)
         {
            return;
         }
         if(_visitedItems[param1])
         {
            return;
         }
         _visitedItems[param1] = true;
         _SafeStr_5930 += 1;
         if(_SafeStr_5930 == _visitedItems.length)
         {
            reevaluateClaimableState();
         }
      }
      
      private function reevaluateClaimableState() : void
      {
         if(_SafeStr_4593.claimState != 2)
         {
            return;
         }
         if(_visitedItems == null || _visitedItems.length == 0)
         {
            return;
         }
         if(_SafeStr_5930 != _visitedItems.length)
         {
            return;
         }
         _SafeStr_4593.makeClaimable();
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get setTitleText() : ITextWindow
      {
         return _window.findChildByName("set_title") as ITextWindow;
      }
      
      private function get setDescText() : ITextWindow
      {
         return _window.findChildByName("set_desc") as ITextWindow;
      }
      
      private function get platformImg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("platform_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get spotlightImg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("spotlight_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get itemRotation() : _SafeCls_1828
      {
         return _window.findChildByName("item_rotation") as _SafeCls_1828;
      }
      
      private function get spotlightBaseImg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("spotlight_base_img") as IStaticBitmapWrapperWindow;
      }
      
      private function get previousButton() : IRegionWindow
      {
         return _window.findChildByName("previous_button") as IRegionWindow;
      }
      
      private function get nextButton() : IRegionWindow
      {
         return _window.findChildByName("next_button") as IRegionWindow;
      }
      
      private function get pageList() : IItemListWindow
      {
         return _window.findChildByName("page_list") as IItemListWindow;
      }
      
      private function get claimContainer() : _SafeCls_1828
      {
         return _window.findChildByName("claim_container") as _SafeCls_1828;
      }
      
      private function get claimText() : ITextWindow
      {
         return _window.findChildByName("claim_txt") as ITextWindow;
      }
      
      private function get claimButton() : _SafeCls_2013
      {
         return _window.findChildByName("claim_btn") as _SafeCls_2013;
      }
      
      private function get claimSpacer() : _SafeCls_1828
      {
         return _window.findChildByName("claim_spacer") as _SafeCls_1828;
      }
      
      private function get itemTitleText() : ITextWindow
      {
         return _window.findChildByName("item_title") as ITextWindow;
      }
      
      private function get itemDescText() : ITextWindow
      {
         return _window.findChildByName("item_desc") as ITextWindow;
      }
      
      private function get productIconWidget() : _SafeCls_2270
      {
         return _window.findChildByName("product_icon") as _SafeCls_2270;
      }
      
      private function get itemScrollArea() : IScrollableListWindow
      {
         return _window.findChildByName("item_scroll_area") as IScrollableListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2380 = "_-F1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4712 = "_-P2R"
 * @identifier _SafeStr_4818 = "_-R2j"
 * @identifier _SafeStr_4874 = "_-71I"
 * @identifier _SafeStr_4925 = "_-Ti"
 * @identifier _SafeStr_5118 = "_-C2S"
 * @identifier _SafeStr_5206 = "_-h1d"
 * @identifier _SafeStr_5401 = "_-m1t"
 * @identifier _SafeStr_5687 = "_-426"
 * @identifier _SafeStr_5930 = "_-wk"
 * @identifier _SafeStr_6988 = "_-gk"
 * @identifier _SafeStr_7258 = "_-A1I"
 * @identifier _SafeStr_8033 = "_-C2Z"
 * @identifier _SafeStr_9482 = "_-y1r"
 */
