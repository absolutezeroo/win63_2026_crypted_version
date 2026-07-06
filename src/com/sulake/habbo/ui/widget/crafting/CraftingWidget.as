package com.sulake.habbo.ui.widget.crafting
{
   import _SafePkg_3516._SafeCls_3886;
   import _SafePkg_3516._SafeCls_3515;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.CraftingWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingInfoController;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingInventoryListController;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingMixerController;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingRecipeListController;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class CraftingWidget extends RoomWidgetBase
   {
      
      public static const MODE_NONE:int = 0;
      
      public static const MODE_SECRET_RECIPE:int = 1;
      
      public static const MODE_PUBLIC_RECIPE:int = 2;
      
      private var _roomUI:RoomUI;
      
      private var _SafeStr_6227:CraftingFurnitureItem;
      
      private var _SafeStr_4876:IModalDialog;
      
      private var _SafeStr_6180:_SafeCls_1828;
      
      private var _SafeStr_5981:CraftingInventoryListController;
      
      private var _SafeStr_5851:CraftingRecipeListController;
      
      private var _SafeStr_5564:CraftingMixerController;
      
      private var _SafeStr_5692:CraftingInfoController;
      
      private var _craftingMode:int = 0;
      
      public function CraftingWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:RoomUI)
      {
         super(param1,param2,assets,localizations);
         _roomUI = param3;
         _SafeStr_5981 = new CraftingInventoryListController(this);
         _SafeStr_5851 = new CraftingRecipeListController(this);
         _SafeStr_5564 = new CraftingMixerController(this);
         _SafeStr_5692 = new CraftingInfoController(this);
         _assets = param3.assets;
         this.handler.widget = this;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide();
         _roomUI = null;
         if(_SafeStr_5981)
         {
            _SafeStr_5981.dispose();
            _SafeStr_5981 = null;
         }
         if(_SafeStr_5851)
         {
            _SafeStr_5851.dispose();
            _SafeStr_5851 = null;
         }
         if(_SafeStr_5564)
         {
            _SafeStr_5564.dispose();
            _SafeStr_5564 = null;
         }
         if(_SafeStr_5692)
         {
            _SafeStr_5692.dispose();
            _SafeStr_5692 = null;
         }
         if(_SafeStr_6180)
         {
            _SafeStr_6180.dispose();
            _SafeStr_6180 = null;
         }
         super.dispose();
      }
      
      public function hide() : void
      {
         handler.removeInventoryUpdateEvent();
         _SafeStr_5564.clearItems();
         _SafeStr_5981.clearItems();
         _SafeStr_5851.clearItems();
         if(craftingInProgress)
         {
            _SafeStr_5692.cancelCrafting();
         }
         _craftingMode = 0;
         if(_SafeStr_4876 != null)
         {
            _SafeStr_4876.dispose();
            _SafeStr_4876 = null;
         }
      }
      
      private function createMainWindow() : void
      {
         if(window != null)
         {
            return;
         }
         _SafeStr_4876 = windowManager.buildModalDialogFromXML(XML(assets.getAssetByName("craftingwidget_xml").content));
         if(!_SafeStr_4876 || !_SafeStr_4876.rootWindow)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = window.findChildByTag("close");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onClose);
         }
         var _loc1_:IItemGridWindow = window.findChildByName("itemgrid_products") as IItemGridWindow;
         _SafeStr_6180 = _loc1_.getGridItemAt(0) as _SafeCls_1828;
         _loc1_.removeGridItem(_SafeStr_6180);
         window.procedure = onInput;
         window.center();
      }
      
      public function populateInventoryItems(param1:Vector.<CraftingFurnitureItem>) : void
      {
         _SafeStr_5981.populateInventoryItems(param1);
      }
      
      public function populateRecipeItems(param1:Vector.<CraftingFurnitureItem>) : void
      {
         _SafeStr_5851.populateRecipeItems(param1);
      }
      
      public function setInfoState(param1:int, ... rest) : void
      {
         if(_SafeStr_5692)
         {
            _SafeStr_5692.setState(param1,rest);
         }
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         var _loc3_:String = param2.name;
         if("header_button_close" === _loc3_)
         {
            hide();
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      public function setInfoText(param1:String) : void
      {
         var _loc2_:ITextWindow = window ? window.findChildByName("header_mixer") as ITextWindow : null;
         if(_loc2_)
         {
            _loc2_.text = param1;
         }
      }
      
      public function showWidget() : void
      {
         if(window)
         {
            return;
         }
         createMainWindow();
         setInfoText("");
         setInfoState(0);
      }
      
      public function showCraftingCategories(param1:Vector.<_SafeCls_3515>, param2:Vector.<String>, param3:IRoomEngine, param4:ISessionDataManager) : void
      {
         var _loc9_:* = undefined;
         var _loc6_:* = null;
         var _loc10_:_SafeCls_2302 = null;
         var _loc12_:_SafeCls_2302 = null;
         var _loc8_:Boolean = false;
         var _loc11_:CraftingFurnitureItem = null;
         var _loc5_:Array = null;
         _loc9_ = new Vector.<CraftingFurnitureItem>(0);
         for each(_loc6_ in param2)
         {
            _loc8_ = false;
            _loc10_ = param4.getFloorItemDataByName(_loc6_);
            if(!_loc10_)
            {
               _loc10_ = param4.getWallItemDataByName(_loc6_);
               _loc8_ = true;
               if(!_loc10_)
               {
                  continue;
               }
            }
            _loc11_ = new CraftingFurnitureItem(null,null,_loc10_);
            _loc5_ = handler.container.inventory.getNonRentedInventoryIds("furni",_loc11_.typeId,_loc8_);
            if(_loc5_ && _loc5_.length > 0)
            {
               _loc11_.inventoryIds = Vector.<int>(_loc5_);
            }
            _loc9_.push(_loc11_);
         }
         populateInventoryItems(_loc9_);
         _loc9_ = new Vector.<CraftingFurnitureItem>(0);
         for each(var _loc7_ in param1)
         {
            _loc10_ = param4.getFloorItemDataByName(_loc7_.furnitureClassName);
            _loc12_ = param4.getWallItemDataByName(_loc7_.furnitureClassName);
            if(_loc10_)
            {
               _loc9_.push(new CraftingFurnitureItem(_loc7_.recipeCode,_loc7_.productCode,_loc10_));
            }
            else if(_loc12_)
            {
               _loc9_.push(new CraftingFurnitureItem(_loc7_.recipeCode,_loc7_.productCode,_loc12_));
            }
         }
         populateRecipeItems(_loc9_);
      }
      
      public function showCraftableProduct(param1:CraftingFurnitureItem) : void
      {
         _SafeStr_6227 = param1;
         if(!_SafeStr_6227)
         {
            return;
         }
         setInfoText(_SafeStr_6227.furnitureData ? _SafeStr_6227.furnitureData.localizedName : "");
         handler.getCraftingRecipe(_SafeStr_6227.recipeCode,_SafeStr_6227.productCode);
      }
      
      public function showCraftingRecipe(param1:Vector.<_SafeCls_3886>) : void
      {
         showCraftableProductView();
         _SafeStr_5851.showRecipe(_SafeStr_6227,param1);
      }
      
      public function clearMixerItems() : void
      {
         if(_SafeStr_5564)
         {
            _SafeStr_5564.clearItems();
         }
      }
      
      public function mixerContentChanged(param1:Vector.<int>) : void
      {
         if(param1.length > 0)
         {
            setInfoState(1000);
            handler.getCraftingRecipesAvailable(param1);
         }
         else
         {
            setInfoState(1);
         }
      }
      
      public function showSecretRecipeView() : void
      {
         if(_craftingMode != 1)
         {
            clearMixerItems();
         }
         _craftingMode = 1;
         setInfoText("");
         setInfoState(1);
      }
      
      public function showCraftableProductView() : void
      {
         if(_craftingMode != 2)
         {
            clearMixerItems();
         }
         _craftingMode = 2;
         setInfoState(6);
      }
      
      public function doCrafting() : void
      {
         switch(_craftingMode - 1)
         {
            case 0:
               handler.doCraftingWithMixer();
               break;
            case 1:
               handler.doCraftingWithRecipe();
         }
      }
      
      public function getSelectedIngredients() : Vector.<int>
      {
         return _SafeStr_5564.collectSelectedFurnitureIds();
      }
      
      public function get inSecretRecipeMode() : Boolean
      {
         return _craftingMode == 1;
      }
      
      public function get craftingInProgress() : Boolean
      {
         return handler.craftingInProgress;
      }
      
      public function get inventoryDirty() : Boolean
      {
         return handler.inventoryDirty;
      }
      
      public function get itemTemplate() : _SafeCls_1828
      {
         return _SafeStr_6180;
      }
      
      public function get handler() : CraftingWidgetHandler
      {
         return _SafeStr_4574 as CraftingWidgetHandler;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return handler.container.sessionDataManager;
      }
      
      public function get inventoryCtrl() : CraftingInventoryListController
      {
         return _SafeStr_5981;
      }
      
      public function get recipeCtrl() : CraftingRecipeListController
      {
         return _SafeStr_5851;
      }
      
      public function get mixerCtrl() : CraftingMixerController
      {
         return _SafeStr_5564;
      }
      
      public function get infoCtrl() : CraftingInfoController
      {
         return _SafeStr_5692;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _SafeStr_4876 ? _SafeStr_4876.rootWindow as _SafeCls_1828 : null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3515 = "_-L2f"
 * @identifier _SafeCls_3886 = "_-12W"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4876 = "_-Py"
 * @identifier _SafeStr_5564 = "_-4w"
 * @identifier _SafeStr_5692 = "_-r1H"
 * @identifier _SafeStr_5851 = "_-M2U"
 * @identifier _SafeStr_5981 = "_-fl"
 * @identifier _SafeStr_6180 = "_-h1C"
 * @identifier _SafeStr_6227 = "_-Q2h"
 */
