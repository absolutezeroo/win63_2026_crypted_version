package com.sulake.habbo.nux
{
   import _SafePkg_2937._SafeCls_3003;
   import _SafePkg_2678._SafeCls_4332;
   import _SafePkg_2678._SafeCls_3375;
   import _SafePkg_2678._SafeCls_4275;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.session.product._SafeCls_80;
   
   public class NuxGiftSelectionView implements _SafeCls_80
   {
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4617:HabboNuxDialogs;
      
      private var _SafeStr_7158:_SafeCls_1828;
      
      private var _SafeStr_6117:Vector.<_SafeCls_3375>;
      
      private var _SafeStr_4643:int;
      
      private var _SafeStr_8622:Vector.<_SafeCls_3003>;
      
      public function NuxGiftSelectionView(param1:HabboNuxDialogs, param2:Vector.<_SafeCls_3375>)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_6117 = param2;
         _SafeStr_4643 = 0;
         _SafeStr_8622 = new Vector.<_SafeCls_3003>();
         if(_SafeStr_4617.sessionDataManager && _SafeStr_4617.sessionDataManager.loadProductData(this))
         {
            show();
         }
      }
      
      public function productDataReady() : void
      {
         show();
      }
      
      public function dispose() : void
      {
         if(_frame)
         {
            _frame.dispose();
            _frame = null;
         }
         _SafeStr_4617 = null;
         _SafeStr_7158 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4617 == null;
      }
      
      private function hide() : void
      {
         if(_SafeStr_4617)
         {
            _SafeStr_4617.destroyNuxOfferView();
         }
      }
      
      private function show() : void
      {
         if(_frame != null)
         {
            _frame.dispose();
         }
         var _loc2_:XmlAsset = _SafeStr_4617.assets.getAssetByName("nux_gift_selection_xml") as XmlAsset;
         _frame = _SafeStr_4617.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_2110;
         if(_frame == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
         populateStep();
      }
      
      private function populateStep() : void
      {
         var _loc6_:int = 0;
         var _loc2_:_SafeCls_4275 = null;
         var _loc12_:_SafeCls_1828 = null;
         var _loc3_:ITextWindow = null;
         var _loc9_:_SafeCls_2013 = null;
         var _loc10_:_SafeCls_1828 = null;
         var _loc14_:IStaticBitmapWrapperWindow = null;
         var _loc13_:String = null;
         var _loc15_:int = 0;
         var _loc4_:_SafeCls_4332 = null;
         var _loc16_:String = null;
         var _loc8_:String = null;
         var _loc11_:_SafeCls_1908 = null;
         var _loc17_:String = null;
         if(!_SafeStr_6117 || !_SafeStr_6117.length)
         {
            return;
         }
         var _loc1_:_SafeCls_3375 = _SafeStr_6117[_SafeStr_4643];
         var _loc5_:IItemListWindow = _frame.findChildByName("nux_gift_selection_list") as IItemListWindow;
         if(!_SafeStr_7158)
         {
            _SafeStr_7158 = _loc5_.getListItemAt(0) as _SafeCls_1828;
         }
         _loc5_.removeListItems();
         var _loc7_:String = decodeURI(_SafeStr_4617.localizationManager.getLocalization("nux.gift.selection.separator",", "));
         _loc6_ = 0;
         while(_loc6_ < _loc1_.options.length)
         {
            _loc2_ = _loc1_.options[_loc6_];
            _loc12_ = _SafeStr_7158.clone() as _SafeCls_1828;
            _loc3_ = _loc12_.getChildByName("option_heading") as ITextWindow;
            _loc9_ = _loc12_.getChildByName("option_button") as _SafeCls_2013;
            _loc10_ = _loc12_.getChildByName("option_thumbnail") as _SafeCls_1828;
            _loc14_ = _loc10_.getChildByName("option_bitmap") as IStaticBitmapWrapperWindow;
            _loc13_ = "";
            if(_loc2_.productOfferList.length)
            {
               _loc15_ = 0;
               while(_loc15_ < _loc2_.productOfferList.length)
               {
                  _loc4_ = _loc2_.productOfferList[_loc15_];
                  _loc16_ = _loc4_.productCode;
                  _loc8_ = _loc4_.localizationKey;
                  if(_loc8_ != null)
                  {
                     _loc13_ += _SafeStr_4617.localizationManager.getLocalization(_loc8_,_loc8_);
                  }
                  else
                  {
                     _loc11_ = _SafeStr_4617.catalog.getProductData(_loc16_);
                     if(_loc11_ && _loc11_.name)
                     {
                        _loc13_ += _loc11_.name;
                     }
                     else
                     {
                        _loc13_ += _SafeStr_4617.localizationManager.getLocalization("product_" + _loc16_ + "_name","product_" + _loc16_ + "_name");
                     }
                  }
                  if(_loc15_ < _loc2_.productOfferList.length - 1)
                  {
                     _loc13_ += _loc7_;
                  }
                  _loc15_++;
               }
            }
            _loc17_ = _loc2_.thumbnailUrl;
            if(_loc17_)
            {
               _loc14_.assetUri = _SafeStr_4617.configuration.getProperty("image.library.url") + _loc17_;
            }
            _loc3_.text = _loc13_;
            _loc9_.name = _loc6_.toString();
            _loc9_.procedure = onSelectOption;
            _loc5_.addListItem(_loc12_);
            _loc6_++;
         }
         _loc5_.arrangeListItems();
         if(_SafeStr_6117.length > 1)
         {
            _frame.caption = _SafeStr_4617.localizationManager.getLocalization("nux.gift.selection.title") + " " + (_SafeStr_4643 + 1) + "/" + _SafeStr_6117.length;
         }
         _frame.center();
      }
      
      private function onSelectOption(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_3375 = null;
         var _loc6_:IItemListWindow = null;
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_3003 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _SafeStr_6117[_SafeStr_4643];
            _loc6_ = _frame.findChildByName("nux_gift_selection_list") as IItemListWindow;
            _loc4_ = _loc6_.getListItemIndex(param2.parent);
            if(_loc4_ == -1)
            {
               return;
            }
            _loc5_ = new _SafeCls_3003(_loc3_.dayIndex,_loc3_.stepIndex,_loc4_);
            _SafeStr_8622.push(_loc5_);
            _SafeStr_4643 = _SafeStr_4643 + 1;
            if(_SafeStr_4643 == _SafeStr_6117.length)
            {
               _SafeStr_4617.onSendGetGifts(_SafeStr_8622);
            }
            else
            {
               show();
            }
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_80 = "_-w1Z"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3003 = "_-I1b"
 * @identifier _SafeCls_3375 = "_-y1d"
 * @identifier _SafeCls_4275 = "_-z1e"
 * @identifier _SafeCls_4332 = "_-O1K"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafePkg_2937 = "_-016"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4643 = "_-y1y"
 * @identifier _SafeStr_6117 = "_-82f"
 * @identifier _SafeStr_7158 = "_-MG"
 * @identifier _SafeStr_8622 = "_-x1r"
 */
