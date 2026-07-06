package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.IItemGrid;
   import com.sulake.habbo.catalog.viewer.ProductContainer;
   import com.sulake.habbo.catalog.viewer._SafeCls_2160;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetUpdateRoomPreviewEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   
   public class SpacesNewCatalogWidget extends ItemGridCatalogWidget implements _SafeCls_47, _SafeCls_2805, IItemGrid
   {
      
      private var _groupNames:Array = ["wallpaper","floor","landscape"];
      
      private var _SafeStr_4800:Array = [];
      
      private var _selectedGroup:int = 0;
      
      private var _SafeStr_6211:Array = [0,0,0];
      
      private var _SafeStr_5431:ISelectorWindow;
      
      private var _categories:Array = ["group.walls","group.floors","group.views"];
      
      public function SpacesNewCatalogWidget(param1:_SafeCls_1828, param2:ISessionDataManager, param3:String)
      {
         super(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         for each(var _loc2_ in _SafeStr_4800)
         {
            for each(var _loc1_ in _loc2_)
            {
               _loc1_.dispose();
            }
         }
         _SafeStr_4800 = null;
      }
      
      override public function init() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1728 = null;
         _SafeCls_51.log("Init Item Group Catalog Widget (Spaces New)");
         createOfferGroups();
         if(!super.init())
         {
            return false;
         }
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         _SafeStr_5431 = _window.findChildByName("groups") as ISelectorWindow;
         if(_SafeStr_5431)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_5431.numSelectables)
            {
               _loc1_ = _SafeStr_5431.getSelectableAt(_loc2_);
               if(_loc1_ is ISelectableWindow)
               {
                  _loc1_.addEventListener("WE_SELECTED",onSelectGroup);
               }
               _loc2_++;
            }
         }
         switchCategory(_categories[_selectedGroup]);
         updateRoomPreview();
         return true;
      }
      
      public function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         var _loc3_:int = int(_SafeStr_6211[_selectedGroup]);
         var _loc2_:_SafeCls_1800 = _SafeStr_4800[_selectedGroup][_loc3_];
         this.select(_loc2_.gridItem,false);
      }
      
      public function selectIndex(param1:int) : void
      {
         var _loc2_:_SafeCls_1800 = null;
         if(param1 > -1 && param1 < _itemGrid.numGridItems)
         {
            _loc2_ = _SafeStr_4800[_selectedGroup][param1];
            this.select(_loc2_.gridItem,false);
         }
      }
      
      override public function select(param1:_SafeCls_2160, param2:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         super.select(param1,false);
         var _loc3_:_SafeCls_1800 = (param1 as ProductContainer).offer;
         if(_loc3_ == null)
         {
            return;
         }
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(_loc3_.product.extraParam));
         _SafeStr_6211[_selectedGroup] = (_SafeStr_4800[_selectedGroup] as Vector.<_SafeCls_1800>).indexOf(_loc3_);
         updateRoomPreview();
      }
      
      private function updateRoomPreview() : void
      {
         var _loc5_:int = int(_SafeStr_6211[0]);
         var _loc6_:int = int(_SafeStr_6211[1]);
         var _loc3_:int = int(_SafeStr_6211[2]);
         var _loc2_:_SafeCls_1800 = _SafeStr_4800[0].length > _loc5_ ? _SafeStr_4800[0][_loc5_] : null;
         var _loc4_:_SafeCls_1800 = _SafeStr_4800[1].length > _loc6_ ? _SafeStr_4800[1][_loc6_] : null;
         var _loc1_:_SafeCls_1800 = _SafeStr_4800[2].length > _loc3_ ? _SafeStr_4800[2][_loc3_] : null;
         if(!_loc4_ || !_loc2_ || !_loc1_)
         {
            return;
         }
         events.dispatchEvent(new CatalogWidgetUpdateRoomPreviewEvent(_loc4_.product.extraParam,_loc2_.product.extraParam,_loc1_.product.extraParam,64));
      }
      
      private function createOfferGroups() : Boolean
      {
         var _loc2_:_SafeCls_1970 = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         for each(var _loc1_ in page.offers)
         {
            if(!(_loc1_.pricingModel == "pricing_model_single" || _loc1_.pricingModel == "pricing_model_multi"))
            {
               continue;
            }
            _loc2_ = _loc1_.product;
            if(_loc2_ == null)
            {
               continue;
            }
            _loc3_ = _loc2_.productClassId;
            if(!(_loc2_.productType == "i" || _loc2_.productType == "s"))
            {
               continue;
            }
            if(_loc2_.furnitureData == null)
            {
               continue;
            }
            _loc4_ = _loc2_.furnitureData.className;
            _loc5_ = _groupNames.indexOf(_loc4_);
            if(_groupNames.indexOf(_loc4_) == -1)
            {
               _groupNames.push(_loc4_);
            }
            while(_SafeStr_4800.length < _groupNames.length)
            {
               _SafeStr_4800.push(new Vector.<_SafeCls_1800>(0));
            }
            switch(_loc4_)
            {
               case "floor":
                  (_SafeStr_4800[_loc5_] as Vector.<_SafeCls_1800>).push(_loc1_);
                  break;
               case "wallpaper":
                  (_SafeStr_4800[_loc5_] as Vector.<_SafeCls_1800>).push(_loc1_);
                  break;
               case "landscape":
                  (_SafeStr_4800[_loc5_] as Vector.<_SafeCls_1800>).push(_loc1_);
                  break;
               default:
                  _SafeCls_51.log("[Spaces Catalog Widget] : " + _loc4_);
            }
         }
         page.replaceOffers(new Vector.<_SafeCls_1800>(0),false);
         return true;
      }
      
      private function onSelectGroup(param1:_SafeCls_1884) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ISelectableWindow = param1.target as ISelectableWindow;
         if(_loc3_)
         {
            _loc2_ = _SafeStr_5431.getSelectableIndex(_loc3_);
            _SafeCls_51.log("select: " + [_loc3_.name,_loc2_]);
            switchCategory(_loc3_.name);
         }
      }
      
      private function switchCategory(param1:String) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         if(disposed)
         {
            return;
         }
         if(!_SafeStr_5431)
         {
            return;
         }
         _SafeStr_5431.setSelected(_SafeStr_5431.getSelectableByName(param1));
         var _loc5_:int = -1;
         switch(param1)
         {
            case "group.walls":
               _loc5_ = 0;
               break;
            case "group.floors":
               _loc5_ = 1;
               break;
            case "group.views":
               _loc5_ = 2;
               break;
            default:
               _loc5_ = -1;
         }
         if(_loc5_ > -1)
         {
            if(_SafeStr_4790 != null)
            {
               _SafeStr_4790.deactivate();
            }
            _SafeStr_4790 = null;
            _selectedGroup = _loc5_;
            if(_itemGrid)
            {
               _itemGrid.destroyGridItems();
            }
            _loc2_ = _SafeStr_4800[_selectedGroup] == null ? new Vector.<_SafeCls_1800>(0) : _SafeStr_4800[_selectedGroup];
            page.replaceOffers(_loc2_,false);
            resetTimer();
            _loc3_ = populateItemGrid();
            loadItemGridGraphics(null,_loc3_);
            if(_SafeStr_4902)
            {
               _SafeStr_4902.start();
            }
            _loc4_ = int(_SafeStr_6211[_selectedGroup]);
            selectIndex(_loc4_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_4790 = "_-r1V"
 * @identifier _SafeStr_4800 = "_-N2d"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5431 = "_-v4"
 * @identifier _SafeStr_6211 = "_-N1C"
 */
