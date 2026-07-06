package com.sulake.habbo.inventory
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.recycler.FurniSlotItem;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class InventoryMainView
   {
      
      private static const COUNTER_MARGIN:int = 3;
      
      private const DEFAULT_VIEW_LOCATION:Point = new Point(120,150);
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_4565:_SafeCls_2110;
      
      private var _SafeStr_4992:String;
      
      private var _SafeStr_7967:_SafeCls_1828;
      
      private var _SafeStr_5774:String;
      
      private var _SafeStr_8540:_SafeCls_1828;
      
      private var _SafeStr_4593:HabboInventory;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_6740:_SafeCls_1828;
      
      private var _SafeStr_6341:_SafeCls_1828;
      
      private var _SafeStr_6853:_SafeCls_1828;
      
      private var _SafeStr_6504:_SafeCls_1828;
      
      private var _SafeStr_6695:_SafeCls_1828;
      
      private var _SafeStr_6918:_SafeCls_1828;
      
      private var _SafeStr_8787:Dictionary;
      
      private var _SafeStr_8645:ITabButtonWindow;
      
      private var _SafeStr_6687:Boolean;
      
      private var _SafeStr_10095:int;
      
      public function InventoryMainView(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_5517 = param3;
         _windowManager = param2;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_4565 ? _SafeStr_4565.visible : false;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_4565 ? _SafeStr_4565.getStateFlag(1) : false;
      }
      
      public function get emptyContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4565)
         {
            return null;
         }
         return _SafeStr_4565.findChildByName("empty_container") as _SafeCls_1828;
      }
      
      public function get loadingContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4565)
         {
            return null;
         }
         return _SafeStr_4565.findChildByName("loading_container") as _SafeCls_1828;
      }
      
      public function get mainContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4565)
         {
            return null;
         }
         return _SafeStr_4565.findChildByName("contentArea") as _SafeCls_1828;
      }
      
      public function dispose() : void
      {
         _SafeStr_6740 = null;
         _SafeStr_6341 = null;
         _SafeStr_6695 = null;
         _SafeStr_6504 = null;
         _SafeStr_6853 = null;
         _SafeStr_6918 = null;
         _SafeStr_4593 = null;
         _SafeStr_7967 = null;
         _SafeStr_8540 = null;
         if(_SafeStr_4565)
         {
            _SafeStr_4565.dispose();
            _SafeStr_4565 = null;
         }
         if(_toolbar)
         {
            if(_toolbar.events)
            {
               _toolbar.events.removeEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
            }
            _toolbar = null;
         }
         _windowManager = null;
         _SafeStr_5517 = null;
      }
      
      private function getWindow() : _SafeCls_2110
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc1_:XmlAsset = null;
         var _loc2_:ITabContextWindow = null;
         var _loc3_:Array = null;
         var _loc5_:ITabButtonWindow = null;
         if(!_SafeStr_4565)
         {
            _loc4_ = _SafeStr_5517.getAssetByName("inventory_xml");
            _loc1_ = XmlAsset(_loc4_);
            _SafeStr_8787 = new Dictionary();
            _SafeStr_4565 = _windowManager.buildFromXML(XML(_loc1_.content)) as _SafeCls_2110;
            if(_SafeStr_4565 != null)
            {
               _SafeStr_4565.position = DEFAULT_VIEW_LOCATION;
               _SafeStr_4565.visible = false;
               _SafeStr_4565.procedure = windowEventProc;
               _SafeStr_4565.setParamFlag(65536,_SafeStr_4593.getBoolean("inventory.allow.scaling"));
               extractWindow("furni");
               extractWindow("collectibles");
               extractWindow("pets");
               extractWindow("bots");
               extractWindow("badges");
               _loc2_ = _SafeStr_4565.findChildByName("tabs") as ITabContextWindow;
               _loc3_ = [];
               while(_loc2_.numTabItems > 0)
               {
                  _loc5_ = _loc2_.getTabItemAt(0);
                  _loc3_.push(_loc5_);
                  _loc2_.removeTabItem(_loc5_);
               }
               for each(_loc5_ in _loc3_)
               {
                  switch(_loc5_.name)
                  {
                     case "collectibles":
                        if(_SafeStr_4593.web3tradeEnabled)
                        {
                           _SafeStr_8645 = _loc5_;
                           _SafeStr_10095 = _loc2_.numTabItems;
                           if(_SafeStr_6687)
                           {
                              _loc2_.addTabItem(_loc5_);
                           }
                        }
                        break;
                     case "bots":
                        if(_SafeStr_4593.getBoolean("inventory.bots.enabled"))
                        {
                           _loc2_.addTabItem(_loc5_);
                        }
                        break;
                     case "rentables":
                        if(!_SafeStr_4593.mergeRentFurni && _SafeStr_4593.getBoolean("duckets.enabled"))
                        {
                           _loc2_.addTabItem(_loc5_);
                        }
                        break;
                     default:
                        _loc2_.addTabItem(_loc5_);
                  }
               }
               _SafeStr_4593.preparingInventoryView();
            }
            _SafeStr_4593.updateUnseenItemCounts();
         }
         if(_SafeStr_4565.y < 0)
         {
            _SafeStr_4565.y = 0;
         }
         if(_SafeStr_4565.x < 0)
         {
            _SafeStr_4565.x = 0;
         }
         return _SafeStr_4565;
      }
      
      public function disableNonTradingTabs(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ITabButtonWindow = null;
         var _loc3_:ITabContextWindow = _SafeStr_4565.findChildByName("tabs") as ITabContextWindow;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.numTabItems)
         {
            _loc2_ = _loc3_.getTabItemAt(_loc4_);
            if(_loc2_.name != "collectibles" && _loc2_.name != "furni")
            {
               Util.disableSection(_loc2_,param1);
            }
            _loc4_ += 1;
         }
      }
      
      public function showCollectiblesTab(param1:Boolean) : void
      {
         if(!_SafeStr_4565)
         {
            _SafeStr_6687 = param1;
            return;
         }
         var _loc2_:ITabContextWindow = _SafeStr_4565.findChildByName("tabs") as ITabContextWindow;
         if(_SafeStr_6687 && !param1)
         {
            _loc2_.removeTabItem(_SafeStr_8645);
         }
         else if(!_SafeStr_6687 && param1)
         {
            _loc2_.addTabItemAt(_SafeStr_8645,_SafeStr_10095);
         }
         _SafeStr_6687 = param1;
      }
      
      public function getCategoryViewId() : String
      {
         return _SafeStr_4992;
      }
      
      public function getSubCategoryViewId() : String
      {
         return _SafeStr_5774;
      }
      
      public function hideInventory() : void
      {
         _SafeStr_4593.closingInventoryView();
         var _loc1_:_SafeCls_1728 = getWindow();
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = false;
      }
      
      public function showInventory() : void
      {
         var _loc1_:_SafeCls_1728 = getWindow();
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = true;
         _SafeStr_4593.inventoryViewOpened(_SafeStr_5774 && _SafeStr_5774.length > 0 ? _SafeStr_5774 : _SafeStr_4992);
      }
      
      public function toggleCategoryView(param1:String, param2:Boolean = true, param3:Boolean = false) : Boolean
      {
         var _loc4_:_SafeCls_1728 = getWindow();
         if(_loc4_ == null)
         {
            return false;
         }
         if(_loc4_.visible)
         {
            if(_SafeStr_4992 == param1)
            {
               if(param2)
               {
                  if(!WindowToggle.isHiddenByOtherWindows(_loc4_))
                  {
                     hideInventory();
                     return false;
                  }
                  _loc4_.activate();
               }
            }
            else
            {
               setViewToCategory(param1);
            }
         }
         else
         {
            if(param3 && _SafeStr_4992 != null && _SafeStr_4992 != param1)
            {
               setViewToCategory(param1);
            }
            _loc4_.visible = true;
            _loc4_.activate();
            if(param1 != _SafeStr_4992 || !_SafeStr_4593.isInventoryCategoryInit(param1))
            {
               setViewToCategory(param1);
            }
            _SafeStr_4593.inventoryViewOpened(param1);
         }
         return true;
      }
      
      public function activate() : void
      {
         var _loc1_:_SafeCls_1728 = getWindow();
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.activate();
      }
      
      public function toggleSubCategoryView(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:_SafeCls_1728 = getWindow();
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.visible)
         {
            if(_SafeStr_5774 == param1)
            {
               if(param2)
               {
                  _loc3_.visible = false;
               }
            }
            else
            {
               setSubViewToCategory(param1);
            }
         }
         else
         {
            _loc3_.visible = true;
            if(param1 != _SafeStr_5774)
            {
               setSubViewToCategory(param1);
            }
         }
      }
      
      public function updateSubCategoryView() : void
      {
         if(_SafeStr_5774 == null)
         {
            return;
         }
         setSubViewToCategory(_SafeStr_5774);
      }
      
      public function setToolbar(param1:IHabboToolbar) : void
      {
         _toolbar = param1;
         _toolbar.events.addEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
      }
      
      public function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:String = null;
         if(param1.type == "WE_SELECTED")
         {
            _loc3_ = ITabContextWindow(param2).selector.getSelected().name;
            if(_loc3_ != _SafeStr_4992)
            {
               resetUnseenCounters(_SafeStr_4992);
               _SafeStr_4593.toggleInventoryPage(_loc3_);
            }
         }
         else if(param1.type == "WME_CLICK")
         {
            if(param2.name == "header_button_close")
            {
               hideInventory();
            }
            if(param2.name == "open_catalog_btn")
            {
               _SafeStr_4593.catalog.openCatalog();
            }
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            if(param2.name == "titlebar")
            {
               _SafeStr_4565.height = _SafeStr_4565.limits.minHeight;
            }
         }
      }
      
      public function updateUnseenFurniCount(param1:int) : void
      {
         if(!_SafeStr_4565)
         {
            return;
         }
         if(!_SafeStr_6740)
         {
            _SafeStr_6740 = createCounter("furni");
         }
         updateCounter(_SafeStr_6740,param1);
      }
      
      public function updateUnseenRentedFurniCount(param1:int) : void
      {
         if(!_SafeStr_4565)
         {
            return;
         }
         if(!_SafeStr_6341)
         {
            _SafeStr_6341 = createCounter("rentables");
         }
         updateCounter(_SafeStr_6341,param1);
      }
      
      public function updateUnseenPetsCount(param1:int) : void
      {
         if(!_SafeStr_4565)
         {
            return;
         }
         if(!_SafeStr_6504)
         {
            _SafeStr_6504 = createCounter("pets");
         }
         updateCounter(_SafeStr_6504,param1);
         _SafeStr_4593.petsModel.updateView();
      }
      
      public function updateUnseenBadgeCount(param1:int) : void
      {
         if(!_SafeStr_4565)
         {
            return;
         }
         if(!_SafeStr_6853)
         {
            _SafeStr_6853 = createCounter("badges");
         }
         updateCounter(_SafeStr_6853,param1);
         _SafeStr_4593.badgesModel.updateView();
      }
      
      public function updateUnseenBotCount(param1:int) : void
      {
         if(!_SafeStr_4565)
         {
            return;
         }
         if(!_SafeStr_6695)
         {
            _SafeStr_6695 = createCounter("bots");
         }
         updateCounter(_SafeStr_6695,param1);
         _SafeStr_4593.botsModel.updateView();
      }
      
      public function updateUnseenCollectiblesCount(param1:int) : void
      {
         if(!_SafeStr_4565)
         {
            return;
         }
         if(!_SafeStr_6918)
         {
            _SafeStr_6918 = createCounter("collectibles");
         }
         updateCounter(_SafeStr_6918,param1);
         _SafeStr_4593.collectiblesModel.updateView();
      }
      
      public function getView(param1:String) : _SafeCls_1828
      {
         return _SafeStr_8787[param1] as _SafeCls_1828;
      }
      
      private function extractWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = mainContainer.getChildByName(param1);
         if(_loc2_)
         {
            _SafeStr_8787[param1] = mainContainer.removeChild(_loc2_);
         }
      }
      
      private function resetUnseenCounters(param1:String) : void
      {
         switch(param1)
         {
            case "furni":
               _SafeStr_4593.furniModel.resetUnseenItems();
               break;
            case "rentables":
               _SafeStr_4593.furniModel.resetUnseenItems();
               break;
            case "pets":
               _SafeStr_4593.petsModel.resetUnseenItems();
               break;
            case "badges":
               _SafeStr_4593.badgesModel.resetUnseenItems();
               break;
            case "collectibles":
               _SafeStr_4593.collectiblesModel.resetUnseenItems();
               break;
            case "bots":
               _SafeStr_4593.botsModel.resetUnseenItems();
         }
      }
      
      private function setViewToCategory(param1:String) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1 == "")
         {
            return;
         }
         if(emptyContainer)
         {
            emptyContainer.visible = false;
         }
         if(loadingContainer)
         {
            loadingContainer.visible = false;
         }
         _SafeStr_4593.checkCategoryInitilization(param1);
         if(mainContainer == null)
         {
            return;
         }
         mainContainer.removeChild(_SafeStr_7967);
         mainContainer.invalidate();
         var _loc2_:_SafeCls_1828 = _SafeStr_4593.getCategoryWindowContainer(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.visible = true;
         mainContainer.addChild(_loc2_);
         _loc2_.height = mainContainer.height;
         _SafeStr_4593.updateView(param1);
         _SafeStr_7967 = _loc2_;
         _SafeStr_4992 = param1;
         var _loc3_:ITabContextWindow = _SafeStr_4565.findChildByName("tabs") as ITabContextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.selector.setSelected(_loc3_.selector.getSelectableByName(param1));
         emptyFurnimaticSlots();
      }
      
      private function emptyFurnimaticSlots() : void
      {
         var _loc2_:int = 0;
         var _loc1_:FurniSlotItem = null;
         var _loc3_:IRecycler = _SafeStr_4593.catalog.getRecycler();
         if(_loc3_ != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.numberOfSlots)
            {
               _loc1_ = _loc3_.getSlotContent(_loc2_);
               if(_loc1_ != null)
               {
                  _loc3_.releaseSlot(_loc2_);
               }
               _loc2_++;
            }
         }
      }
      
      private function enableScaling() : void
      {
         _SafeStr_4565.height = _SafeStr_4565.limits.minHeight;
         _SafeStr_4565.setParamFlag(65536,true);
         _SafeStr_4565.findChildByName("top_content").setParamFlag(2048,true);
      }
      
      private function disableScaling() : void
      {
         _SafeStr_4565.height = _SafeStr_4565.limits.minHeight;
         _SafeStr_4565.setParamFlag(65536,false);
         _SafeStr_4565.findChildByName("top_content").setParamFlag(2048,false);
      }
      
      private function setSubViewToCategory(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         _SafeStr_4593.checkCategoryInitilization(param1);
         var _loc2_:_SafeCls_1828 = _SafeStr_4565.findChildByName("subContentArea") as _SafeCls_1828;
         while(_loc2_.numChildren > 0)
         {
            _loc2_.removeChildAt(0);
         }
         var _loc3_:_SafeCls_1828 = _SafeStr_4593.getCategorySubWindowContainer(param1);
         if(_loc3_ != null)
         {
            disableScaling();
            _loc2_.visible = true;
            _loc3_.visible = true;
            _loc2_.addChild(_loc3_);
         }
         else
         {
            enableScaling();
            _loc2_.visible = false;
         }
         _loc2_.y = _SafeStr_4565.findChildByName("top_content").rectangle.bottom + 5;
         resizeToFitContents();
         if(_SafeStr_4565.parent != null)
         {
            if(_SafeStr_4565.x + _SafeStr_4565.width > _SafeStr_4565.parent.width)
            {
               _SafeStr_4565.x = _SafeStr_4565.parent.width - _SafeStr_4565.width;
            }
            if(_SafeStr_4565.y + _SafeStr_4565.height > _SafeStr_4565.parent.height)
            {
               _SafeStr_4565.y = (_SafeStr_4565.parent.height - _SafeStr_4565.height) * 0.5;
            }
            if(_SafeStr_4565.y < 0)
            {
               _SafeStr_4565.y = 0;
            }
         }
         _SafeStr_8540 = _loc3_;
         _SafeStr_5774 = param1;
      }
      
      public function resizeToFitContents() : void
      {
         var _loc1_:_SafeCls_1828 = _SafeStr_4565.findChildByName("subContentArea") as _SafeCls_1828;
         if(_loc1_.visible)
         {
            _loc1_.height = Util.getLowestPoint(_loc1_);
         }
         else
         {
            _loc1_.height = 0;
         }
         _SafeStr_4565.resizeToFitContent();
      }
      
      private function createCounter(param1:String) : _SafeCls_1828
      {
         var _loc3_:_SafeCls_1828 = _windowManager.createUnseenItemCounter();
         var _loc2_:_SafeCls_1828 = _SafeStr_4565.findChildByName(param1) as _SafeCls_1828;
         if(_loc2_)
         {
            _loc2_.addChild(_loc3_);
            _loc3_.x = _loc2_.width - _loc3_.width - 3;
            _loc3_.y = 3;
         }
         return _loc3_;
      }
      
      private function updateCounter(param1:_SafeCls_1828, param2:int) : void
      {
         var _loc5_:ILabelWindow = null;
         param1.findChildByName("count").caption = param2.toString();
         param1.visible = param2 > 0;
         var _loc3_:String = "";
         switch(param1)
         {
            case _SafeStr_6695:
               _loc3_ = "bots";
               break;
            case _SafeStr_6918:
               _loc3_ = "collectibles";
               break;
            case _SafeStr_6504:
               _loc3_ = "pets";
               break;
            case _SafeStr_6853:
               _loc3_ = "badges";
               break;
            case _SafeStr_6740:
               _loc3_ = "furni";
               break;
            case _SafeStr_6341:
               _loc3_ = "rentables";
               break;
            case _SafeStr_6341:
               _loc3_ = "rentables";
         }
         var _loc4_:_SafeCls_1828 = _SafeStr_4565.findChildByName(_loc3_) as _SafeCls_1828;
         if(_loc4_)
         {
            _loc5_ = _loc4_.getChildByTag("TITLE") as ILabelWindow;
            if(_loc5_)
            {
               if(param1.visible)
               {
                  _loc5_.margins.right = param1.width + 2 * 3;
               }
               else
               {
                  _loc5_.margins.right = _loc5_.margins.left;
               }
               _loc4_.width = _loc5_.width;
               param1.x = _loc4_.width - param1.width - 3;
            }
         }
      }
      
      public function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.iconId != "HTIE_ICON_INVENTORY")
         {
            return;
         }
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            if(_SafeStr_4992 == "pets")
            {
               toggleCategoryView("pets");
            }
            else if(_SafeStr_4992 == "furni")
            {
               toggleCategoryView("furni");
            }
            else if(_SafeStr_4992 == "rentables")
            {
               toggleCategoryView("rentables");
            }
            else if(_SafeStr_4992 == "badges")
            {
               toggleCategoryView("badges");
            }
            else if(_SafeStr_4992 == "bots")
            {
               toggleCategoryView("bots");
            }
            else if(_SafeStr_4992 == "collectibles")
            {
               toggleCategoryView("furni");
            }
            else if(_SafeStr_4593 != null)
            {
               _SafeStr_4593.toggleInventoryPage("furni");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4992 = "_-L1s"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_5774 = "_-O2X"
 * @identifier _SafeStr_6341 = "_-ta"
 * @identifier _SafeStr_6504 = "_-XD"
 * @identifier _SafeStr_6687 = "_-uo"
 * @identifier _SafeStr_6695 = "_-IL"
 * @identifier _SafeStr_6740 = "_-z1U"
 * @identifier _SafeStr_6853 = "_-Gs"
 * @identifier _SafeStr_6918 = "_-K11"
 * @identifier _SafeStr_7967 = "_-81H"
 * @identifier _SafeStr_8540 = "_-a2w"
 * @identifier _SafeStr_8645 = "_-tp"
 * @identifier _SafeStr_8787 = "_-i1M"
 * @identifier _SafeStr_10095 = "_-s1j"
 */
