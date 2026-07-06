package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_1714._SafeCls_3976;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetApproveNameResultEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColourIndexEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColoursEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetPurchaseOverrideEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSellablePetPalettesEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class PetsCatalogWidget extends CatalogWidget implements _SafeCls_2805, _SafeCls_1739
   {
      
      private var _offers:_SafeCls_481;
      
      private var _SafeStr_4989:int = -1;
      
      private var _SafeStr_5195:int = 0;
      
      private var _SafeStr_5635:int = 0;
      
      private var _selectedProductCode:String;
      
      private var _SafeStr_5853:Boolean = false;
      
      private var _availablePalettes:Array;
      
      private var _availableColors:Array;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_5454:_SafeCls_1728;
      
      private var _SafeStr_9266:int = -1;
      
      private var _SafeStr_4562:_SafeCls_1728;
      
      public function PetsCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5853 = false;
         _offers.dispose();
         _offers = null;
         _availablePalettes = null;
         _availableColors = null;
         _catalog = null;
         _SafeStr_5454 = null;
         super.dispose();
         _SafeStr_5769 = true;
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_5853 = false;
         var _loc2_:_SafeCls_1728 = window.findChildByName("ctlg_buy_button");
         _SafeStr_4562 = window.findChildByName("name_input_text");
         if(_SafeStr_4562 == null)
         {
            return false;
         }
         _SafeStr_4562.caption = "";
         _offers = new _SafeCls_481();
         if(page.offers.length == 0)
         {
            return false;
         }
         var _loc1_:_SafeCls_1800 = page.offers[0];
         _SafeStr_4989 = getPetTypeIndexFromProduct(_loc1_.localizationId);
         if(_SafeStr_4989 >= 8)
         {
            return false;
         }
         updateAvailablePalettes(_loc1_.localizationId);
         _selectedProductCode = _loc1_.localizationId;
         updateAvailableColors();
         _offers.add(_SafeStr_4989,_loc1_);
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("COLOUR_INDEX",onColourIndex);
         events.addEventListener("CWE_APPROVE_RESULT",onApproveNameResult);
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         events.addEventListener("SELLABLE_PET_PALETTES",onSellablePetPalettes);
         return true;
      }
      
      private function updateAvailableColors() : void
      {
         _availableColors = [];
         if(_SafeStr_4989 == 0)
         {
            _availableColors = [16743226,16750435,16764339,16094464,16498012,16704690,15586304,16115545,16513201,8694111,11585939,14413767,6664599,9553845,12971486,8358322,10002885,13292268,10780600,12623573,14403561,12418717,14327229,15517403,14515069,15764368,16366271,11250603,13948116,16777215,14256481,14656129,15848130,14005087,14337152,15918540,15118118,15531929,9764857,11258085];
         }
         else if(_SafeStr_4989 == 1)
         {
            _availableColors = [16743226,16750435,16764339,16094464,16498012,16704690,15586304,16115545,16513201,8694111,11585939,14413767,6664599,9553845,12971486,8358322,10002885,13292268,10780600,12623573,14403561,12418717,14327229,15517403,14515069,15764368,16366271,11250603,13948116,16777215,14256481,14656129,15848130,14005087,14337152,15918540,15118118,15531929,9764857,11258085];
         }
         else if(_SafeStr_4989 == 2)
         {
            _availableColors = [16579283,15378351,8830016,15257125,9340985,8949607,6198292,8703620,9889626,8972045,12161285,13162269,8620113,12616503,8628101,13827840,9764857];
         }
         else if(_SafeStr_4989 == 3)
         {
            _availableColors = [16777215,15658734,14540253];
         }
         else if(_SafeStr_4989 == 4)
         {
            _availableColors = [16777215,16053490,15464440,16248792,15396319,15007487];
         }
         else if(_SafeStr_4989 == 5)
         {
            _availableColors = [16777215,15658734,14540253];
         }
         else if(_SafeStr_4989 == 6)
         {
            _availableColors = [16777215,15658734,14540253,16767177,16770205,16751331];
         }
         else if(_SafeStr_4989 == 7)
         {
            _availableColors = [13421772,11447982,16751331,10149119,16763290,16743786];
         }
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent = null) : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         events.dispatchEvent(new CatalogWidgetPurchaseOverrideEvent(onPurchase));
         var _loc2_:Offer = _offers.getWithIndex(0);
         if(_loc2_ != null)
         {
            events.dispatchEvent(new SelectProductEvent(_loc2_));
         }
         var _loc4_:Array = [];
         for each(var _loc3_ in _availableColors)
         {
            _loc4_.push(_loc3_);
         }
         events.dispatchEvent(new CatalogWidgetColoursEvent(_loc4_,"ctlg_clr_27x22_1","ctlg_clr_27x22_2","ctlg_clr_27x22_3"));
      }
      
      private function onPurchase(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_5853)
         {
            _SafeCls_51.log("* Cannot buy a pet, pending previous name approval.");
         }
         if(getPurchaseParameters() == "")
         {
            return;
         }
         _SafeStr_5853 = true;
         _catalog.approveName(_SafeStr_4562.caption,1);
      }
      
      public function onDropMenuEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WE_SELECTED")
         {
            _loc3_ = int(_SafeCls_2308(param2).selection);
            if(_availablePalettes == null || _loc3_ >= _availablePalettes.length)
            {
               return;
            }
            _SafeStr_5195 = _loc3_;
            updateImage();
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         updateImage();
      }
      
      private function onColourIndex(param1:CatalogWidgetColourIndexEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_5635 = param1.index;
         if(_SafeStr_5635 < 0 || _SafeStr_5635 > _availableColors.length)
         {
            _SafeStr_5635 = 0;
         }
         updateImage();
      }
      
      private function onApproveNameResult(param1:CatalogWidgetApproveNameResultEvent) : void
      {
         var nameValidationInfo:String;
         var extraParameter:String;
         var event:CatalogWidgetApproveNameResultEvent = param1;
         if(event == null || !_SafeStr_5853)
         {
            return;
         }
         _SafeStr_5853 = false;
         nameValidationInfo = event.nameValidationInfo;
         if(event.result != 0)
         {
            _catalog.purchaseWillBeGift(false);
         }
         switch(event.result - 1)
         {
            case 0:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("long",nameValidationInfo),0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               return;
            case 1:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("short",nameValidationInfo),0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               return;
            case 2:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("chars",nameValidationInfo),0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               return;
            case 3:
               _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}",constructErrorMessage("bobba",nameValidationInfo),0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               return;
            default:
               extraParameter = getPurchaseParameters();
               if(extraParameter == "")
               {
                  _SafeCls_51.log("* Not enough information to buy a pet!");
                  return;
               }
               _SafeCls_51.log("* Will buy pet as " + extraParameter);
               _catalog.showPurchaseConfirmation(_offers.getWithIndex(0),page.pageId,extraParameter,1,null,null,true,getPetImage());
               return;
         }
      }
      
      private function constructErrorMessage(param1:String, param2:String) : String
      {
         var _loc4_:_SafeCls_85 = _catalog.localization;
         var _loc3_:String = "catalog.alert.petname." + param1;
         var _loc6_:String = _loc3_ + ".additionalInfo";
         _loc4_.registerParameter(_loc6_,"additional_info",param2);
         var _loc7_:String = _loc4_.getLocalization(_loc3_);
         var _loc5_:String = _loc4_.getLocalization(_loc6_);
         if(param2 != null && param2.length > 0 && _loc5_ != null && _loc5_.length > 0)
         {
            _loc7_ = _loc5_;
         }
         return _loc7_;
      }
      
      private function onSellablePetPalettes(param1:CatalogWidgetSellablePetPalettesEvent) : void
      {
         if(param1.productCode == _selectedProductCode)
         {
            _availablePalettes = parseSellablePalettes(param1.sellablePalettes);
            _SafeStr_5195 = 0;
            updatePaletteSelections();
         }
      }
      
      private function parseSellablePalettes(param1:Array) : Array
      {
         if(!param1)
         {
            return null;
         }
         var _loc2_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(_loc3_.type == _SafeStr_4989 && _loc3_.sellable)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      private function updatePaletteSelections() : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_3976 = null;
         var _loc1_:_SafeCls_85 = _catalog.localization;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _availablePalettes.length)
         {
            _loc3_ = _availablePalettes[_loc4_] as _SafeCls_3976;
            _loc2_.push(_loc1_.getLocalization(getRaceLocalizationKey(_SafeStr_4989,_loc3_.breedId),getRaceLocalizationKey(_SafeStr_4989,_loc3_.breedId)));
            _loc4_++;
         }
         var _loc5_:_SafeCls_2308 = window.findChildByName("type_drop_menu") as _SafeCls_2308;
         if(_loc5_ == null)
         {
            return;
         }
         if(_loc2_.length > 1)
         {
            _loc5_.populate(_loc2_);
            _loc5_.selection = 0;
            _loc5_.procedure = onDropMenuEvent;
            _loc5_.visible = true;
         }
         else
         {
            _loc5_.visible = false;
         }
         updateImage();
      }
      
      private function getPetImage() : BitmapData
      {
         var _loc1_:Offer = _offers.getWithIndex(0);
         if(_loc1_ == null)
         {
            return null;
         }
         if(_availablePalettes == null || _SafeStr_5195 >= _availablePalettes.length)
         {
            return null;
         }
         var _loc2_:* = 16777215;
         if(_SafeStr_5635 >= 0 && _SafeStr_5635 < _availableColors.length)
         {
            _loc2_ = uint(_availableColors[_SafeStr_5635]);
         }
         var _loc4_:int = _SafeStr_4989;
         var _loc3_:_SafeCls_3976 = _availablePalettes[_SafeStr_5195] as _SafeCls_3976;
         var _loc5_:int = _loc3_.paletteId;
         var _loc6_:_SafeCls_2163 = _catalog.roomEngine.getPetImage(_loc4_,_loc5_,_loc2_,new Vector3d(90,0,0),64,this);
         if(_loc6_ != null)
         {
            _SafeStr_9266 = _loc6_.id;
            return _loc6_.data;
         }
         return null;
      }
      
      private function updateImage() : void
      {
         var _loc1_:Offer = _offers.getWithIndex(0);
         if(_loc1_ == null || _SafeStr_5195 < 0)
         {
            return;
         }
         var _loc2_:BitmapData = getPetImage();
         if(_loc2_ != null)
         {
            setPreviewImage(_loc2_,true);
         }
         var _loc3_:_SafeCls_1728 = window.findChildByName("ctlg_teaserimg_1");
         _SafeStr_5454 = _catalog.utils.showPriceOnProduct(_loc1_,_window,_SafeStr_5454,_loc3_,-6,false,6);
      }
      
      private function getPurchaseParameters() : String
      {
         var color:uint;
         var data:_SafeCls_3976;
         var paletteId:int;
         var p:String;
         var name:String = _SafeStr_4562.caption;
         if(name == null || name.length == 0)
         {
            _catalog.windowManager.alert("${catalog.alert.purchaseerror.title}","${catalog.alert.petname.empty}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               param1.dispose();
            });
            return "";
         }
         if(_availablePalettes == null || _SafeStr_5195 >= _availablePalettes.length)
         {
            return "";
         }
         if(_SafeStr_5635 >= _availableColors.length)
         {
            return "";
         }
         color = uint(_availableColors[_SafeStr_5635]);
         data = _availablePalettes[_SafeStr_5195] as _SafeCls_3976;
         paletteId = data.paletteId;
         p = name + String.fromCharCode(10) + paletteId + String.fromCharCode(10) + addZeroPadding(color.toString(16).toUpperCase(),6);
         return p;
      }
      
      private function setPreviewImage(param1:BitmapData, param2:Boolean) : void
      {
         var _loc6_:_SafeCls_2133 = null;
         var _loc5_:int = 0;
         var _loc3_:BitmapData = null;
         var _loc4_:Point = null;
         if(!window.disposed)
         {
            if(param1 == null)
            {
               param1 = new BitmapData(1,1);
               param2 = true;
            }
            _loc6_ = window.findChildByName("ctlg_teaserimg_1") as _SafeCls_2133;
            if(_loc6_ != null)
            {
               if(_loc6_.bitmap == null)
               {
                  _loc6_.bitmap = new BitmapData(_loc6_.width,_loc6_.height,true,16777215);
               }
               _loc6_.bitmap.fillRect(_loc6_.bitmap.rect,16777215);
               _loc5_ = 2;
               _loc3_ = new BitmapData(param1.width * _loc5_,param1.height * _loc5_,true,16777215);
               _loc3_.draw(param1,new Matrix(_loc5_,0,0,_loc5_));
               _loc4_ = new Point((_loc6_.width - _loc3_.width) / 2,(_loc6_.height - _loc3_.height) / 2);
               _loc6_.bitmap.copyPixels(_loc3_,_loc3_.rect,_loc4_,null,null,true);
               _loc6_.invalidate();
               _loc3_.dispose();
            }
         }
         if(param2)
         {
            param1.dispose();
         }
      }
      
      private function getPetTypeIndexFromProduct(param1:String) : int
      {
         if(param1.length == 0)
         {
            return 0;
         }
         var _loc2_:int = 0;
         _loc2_ = param1.length - 1;
         while(_loc2_ >= 0)
         {
            if(isNaN(parseInt(param1.charAt(_loc2_))))
            {
               break;
            }
            _loc2_--;
         }
         if(_loc2_ > 0)
         {
            return int(param1.substring(_loc2_ + 1));
         }
         return -1;
      }
      
      private function getRaceLocalizationKey(param1:int, param2:int) : String
      {
         return "pet.breed." + param1 + "." + param2;
      }
      
      private function addZeroPadding(param1:String, param2:int) : String
      {
         while(param1.length < param2)
         {
            param1 = "0" + param1;
         }
         return param1;
      }
      
      private function updateAvailablePalettes(param1:String) : void
      {
         var _loc2_:Array = null;
         if(_availablePalettes == null)
         {
            _loc2_ = _catalog.getSellablePetPalettes(param1);
            _availablePalettes = parseSellablePalettes(_loc2_);
            _SafeStr_5195 = 0;
            if(_availablePalettes != null)
            {
               updatePaletteSelections();
            }
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         if(param1 == _SafeStr_9266)
         {
            setPreviewImage(param2,true);
            onWidgetsInitialized();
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
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeCls_3976 = "_-ap"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_4562 = "_-RV"
 * @identifier _SafeStr_4989 = "_-811"
 * @identifier _SafeStr_5195 = "_-Z1C"
 * @identifier _SafeStr_5454 = "_-n9"
 * @identifier _SafeStr_5635 = "_-T1l"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5853 = "_-df"
 * @identifier _SafeStr_9266 = "_-M1X"
 */
