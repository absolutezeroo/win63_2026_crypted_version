package com.sulake.habbo.inventory.pets
{
   import _SafePkg_2554._SafeCls_3943;
   import _SafePkg_2554._SafeCls_2577;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.pets.PetCustomPart;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PetsView implements IInventoryView, _SafeCls_1739
   {
      
      private static const _SafeStr_11511:int = -1;
      
      private static const _SafeStr_10728:int = -1;
      
      private static const UNSEEN_SYMBOL_MARGIN:int = 4;
      
      private const STATE_NULL:int = 0;
      
      private const STATE_INITIALIZING:int = 1;
      
      private const STATE_EMPTY:int = 2;
      
      private const STATE_CONTENT:int = 3;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4570:PetsModel;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5211:IItemGridWindow;
      
      private var _roomEngine:IRoomEngine;
      
      private var _gridItems:_SafeCls_481;
      
      private var _SafeStr_4790:PetsGridItem;
      
      private var _SafeStr_6499:int = 0;
      
      private var _SafeStr_8200:int;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _SafeStr_5811:int = -1;
      
      private var _SafeStr_5476:Array = [-1];
      
      private var _ignoreTypeFilterEvents:Boolean = false;
      
      private var _SafeStr_6062:int = -1;
      
      private var _SafeStr_5605:Array = [-1];
      
      private var _ignoreRarityFilterEvents:Boolean = false;
      
      public function PetsView(param1:PetsModel, param2:_SafeCls_63, param3:_SafeCls_76, param4:IRoomEngine)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_5517 = param3;
         _windowManager = param2;
         _roomEngine = param4;
         _gridItems = new _SafeCls_481();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_4550 && _SafeStr_4550.parent != null && _SafeStr_4550.visible;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _windowManager = null;
            _SafeStr_4570 = null;
            _SafeStr_4550 = null;
            _disposed = true;
         }
      }
      
      public function update() : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         updateGrid();
         updatePreview(_SafeStr_4790);
         updateContainerVisibility();
      }
      
      public function removePet(param1:int) : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         var _loc2_:PetsGridItem = _gridItems.remove(param1) as PetsGridItem;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_5211.removeGridItem(_loc2_.window);
         if(_SafeStr_4790 == _loc2_)
         {
            _SafeStr_4790 = null;
            selectFirst();
         }
      }
      
      public function addPet(param1:_SafeCls_2577) : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(_gridItems.getValue(param1.id) != null)
         {
            return;
         }
         var _loc2_:PetsGridItem = new PetsGridItem(this,param1,_windowManager,_SafeStr_5517,_SafeStr_4570.isUnseen(param1.id));
         if(_loc2_ != null)
         {
            _SafeStr_5211.addGridItem(_loc2_.window);
            _gridItems.add(param1.id,_loc2_);
            if(_SafeStr_4790 == null)
            {
               selectFirst();
            }
         }
      }
      
      public function placePetToRoom(param1:int, param2:Boolean = false) : void
      {
         _SafeStr_4570.placePetToRoom(param1,param2);
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            init();
         }
         if(_SafeStr_4550 == null)
         {
            return null;
         }
         if(_SafeStr_4550.disposed)
         {
            return null;
         }
         return _SafeStr_4550;
      }
      
      public function setSelectedGridItem(param1:PetsGridItem) : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         if(_SafeStr_4790 != null)
         {
            _SafeStr_4790.setSelected(false);
         }
         _SafeStr_4790 = param1;
         if(_SafeStr_4790 != null)
         {
            _SafeStr_4790.setSelected(true);
         }
         updatePreview(param1);
      }
      
      public function updateState() : void
      {
         var _loc2_:int = 0;
         if(!_SafeStr_4755)
         {
            return;
         }
         var _loc1_:_SafeCls_481 = _SafeStr_4570.pets;
         if(!_SafeStr_4570.isListInitialized())
         {
            _loc2_ = 1;
         }
         else if(!_loc1_ || _loc1_.length == 0)
         {
            _loc2_ = 2;
         }
         else
         {
            _loc2_ = 3;
         }
         if(_SafeStr_6499 == _loc2_)
         {
            return;
         }
         _SafeStr_6499 = _loc2_;
         updateContainerVisibility();
         if(_SafeStr_6499 == 3)
         {
            updateGrid();
            updatePreview();
         }
      }
      
      public function getPetImage(param1:_SafeCls_2577, param2:int, param3:Boolean, param4:PetsGridItem = null, param5:int = 64, param6:String = null) : BitmapData
      {
         var _loc9_:int = 0;
         var _loc10_:_SafeCls_3943 = param1.figureData;
         var _loc7_:BitmapData = null;
         var _loc8_:uint = parseInt(_loc10_.color,16);
         var _loc13_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc10_.customPartCount * 3)
         {
            _loc13_.push(new PetCustomPart(_loc10_.customParts[_loc9_],_loc10_.customParts[_loc9_ + 1],_loc10_.customParts[_loc9_ + 2]));
            _loc9_ += 3;
         }
         var _loc12_:_SafeCls_2163 = _roomEngine.getPetImage(_loc10_.typeId,_loc10_.paletteId,_loc8_,new Vector3d(param2 * 45),param5,this,param3,0,_loc13_,param6);
         if(_loc12_ != null)
         {
            _loc7_ = _loc12_.data;
            if(param4 != null)
            {
               param4.imageDownloadId = _loc12_.id;
            }
            else if(param3)
            {
               _SafeStr_8200 = _loc12_.id;
            }
         }
         if(_loc7_ == null)
         {
            _loc7_ = new BitmapData(30,30,false,4289374890);
         }
         return _loc7_;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(param1 == _SafeStr_8200)
         {
            updatePreview(_SafeStr_4790);
            return;
         }
         for each(var _loc3_ in _gridItems)
         {
            if(_loc3_.imageDownloadId == param1)
            {
               _loc3_.setPetImage(param2);
               return;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function selectFirst() : void
      {
         var _loc1_:Array = getVisiblePetIds();
         if(_loc1_.length == 0)
         {
            updatePreview();
            return;
         }
         setSelectedGridItem(_gridItems.getValue(_loc1_[0]));
      }
      
      public function selectById(param1:int) : void
      {
         setSelectedGridItem(_gridItems.getValue(param1));
      }
      
      private function updateGrid() : void
      {
         var _loc6_:int = 0;
         var _loc5_:PetsGridItem = null;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         var _loc1_:Array = _gridItems.getKeys();
         var _loc2_:Array = _SafeStr_4570.pets ? _SafeStr_4570.pets.getKeys() : [];
         _SafeStr_5211.lock();
         for each(_loc6_ in _loc1_)
         {
            if(_loc2_.indexOf(_loc6_) == -1)
            {
               removePet(_loc6_);
            }
         }
         for each(_loc6_ in _loc2_)
         {
            if(_loc1_.indexOf(_loc6_) == -1)
            {
               addPet(_SafeStr_4570.pets.getValue(_loc6_));
            }
            _loc5_ = _gridItems.getValue(_loc6_);
            _loc5_.setUnseen(_SafeStr_4570.isUnseen(_loc6_));
         }
         updateFilterOptions();
         var _loc3_:Array = getVisiblePetIds(_loc2_);
         _SafeStr_5211.removeGridItems();
         for each(_loc6_ in _loc3_)
         {
            _SafeStr_5211.addGridItem(PetsGridItem(_gridItems.getValue(_loc6_)).window);
         }
         _SafeStr_5211.unlock();
         if((int(_SafeStr_4790 != null && _SafeStr_4790.pet != null ? _SafeStr_4790.pet.id : -1)) == -1 || _loc3_.indexOf(-1) == -1)
         {
            if(_SafeStr_4790 != null)
            {
               _SafeStr_4790.setSelected(false);
               _SafeStr_4790 = null;
            }
            selectFirst();
         }
      }
      
      private function startPlacingHandler(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4790 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2577 = _SafeStr_4790.pet;
         if(_loc2_ == null)
         {
            return;
         }
         placePetToRoom(_loc2_.id);
      }
      
      private function updateContainerVisibility() : void
      {
         if(_SafeStr_4570.controller.currentCategoryId != "pets")
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4570.controller.view.loadingContainer;
         var _loc5_:_SafeCls_1828 = _SafeStr_4570.controller.view.emptyContainer;
         var _loc4_:_SafeCls_1728 = _SafeStr_4550.findChildByName("options_container");
         var _loc1_:_SafeCls_1728 = _SafeStr_4550.findChildByName("filter.rarity");
         var _loc6_:_SafeCls_1728 = _SafeStr_4550.findChildByName("grid");
         var _loc3_:_SafeCls_1728 = _SafeStr_4550.findChildByName("preview_container");
         switch(_SafeStr_6499 - 1)
         {
            case 0:
               if(_loc2_)
               {
                  _loc2_.visible = true;
               }
               if(_loc5_)
               {
                  _loc5_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               _loc6_.visible = false;
               _loc3_.visible = false;
               break;
            case 1:
               if(_loc2_)
               {
                  _loc2_.visible = false;
               }
               if(_loc5_)
               {
                  _loc5_.visible = true;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               _loc6_.visible = false;
               _loc3_.visible = false;
               break;
            case 2:
               if(_loc2_)
               {
                  _loc2_.visible = false;
               }
               if(_loc5_)
               {
                  _loc5_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = true;
               }
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               _loc6_.visible = true;
               _loc3_.visible = true;
         }
      }
      
      private function updatePreview(param1:PetsGridItem = null) : void
      {
         var _loc15_:BitmapData = null;
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc11_:Boolean = false;
         var _loc16_:_SafeCls_2577 = null;
         var _loc3_:BitmapData = null;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         var _loc17_:int = 4;
         var _loc14_:Boolean = true;
         var _loc4_:String = null;
         _SafeStr_8200 = -1;
         if(param1 == null || param1.pet == null)
         {
            _loc15_ = new BitmapData(1,1);
            _loc8_ = "";
            _loc7_ = "";
            _loc11_ = false;
         }
         else
         {
            _loc16_ = param1.pet;
            _loc8_ = _loc16_.name;
            _loc7_ = getPetTypeLabel(_loc16_.typeId);
            if(_loc16_.typeId == 16)
            {
               _loc17_ = 2;
               _loc14_ = true;
               if(_loc16_.level >= 7)
               {
                  _loc4_ = "std";
               }
               else
               {
                  _loc4_ = "grw" + _loc16_.level;
               }
            }
            _loc15_ = getPetImage(_loc16_,_loc17_,_loc14_,null,64,_loc4_);
            _loc11_ = true;
         }
         var _loc10_:_SafeCls_2133 = _SafeStr_4550.findChildByName("preview_image") as _SafeCls_2133;
         if(_loc10_ != null)
         {
            _loc3_ = new BitmapData(_loc10_.width,_loc10_.height);
            _loc3_.fillRect(_loc3_.rect,0);
            _loc3_.copyPixels(_loc15_,_loc15_.rect,new Point(_loc3_.width / 2 - _loc15_.width / 2,_loc3_.height / 2 - _loc15_.height / 2));
            _loc10_.bitmap = _loc3_;
         }
         _loc15_.dispose();
         var _loc6_:ITextWindow = _SafeStr_4550.findChildByName("preview_text") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc8_;
         }
         _loc6_ = _SafeStr_4550.findChildByName("preview_description") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc7_;
         }
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = false;
         if(_SafeStr_4570.roomSession != null)
         {
            _loc12_ = _SafeStr_4570.roomSession.arePetsAllowed;
            _loc13_ = _SafeStr_4570.roomSession.isRoomOwner;
         }
         var _loc2_:String = "";
         if(!_loc13_)
         {
            if(_loc12_)
            {
               _loc2_ = "${inventory.pets.allowed}";
            }
            else
            {
               _loc2_ = "${inventory.pets.forbidden}";
            }
         }
         _loc6_ = _SafeStr_4550.findChildByName("preview_info") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc2_;
         }
         var _loc9_:_SafeCls_2013 = _SafeStr_4550.findChildByName("place_button") as _SafeCls_2013;
         if(_loc9_ != null)
         {
            if(_loc11_ && (_loc13_ || _loc12_))
            {
               _loc9_.enable();
            }
            else
            {
               _loc9_.disable();
            }
         }
      }
      
      private function init() : void
      {
         var _loc1_:_SafeCls_2013 = null;
         _SafeStr_4550 = _SafeStr_4570.controller.view.getView("pets");
         _SafeStr_4550.visible = false;
         _SafeStr_4550.procedure = windowEventProc;
         _SafeStr_5211 = _SafeStr_4550.findChildByName("grid") as IItemGridWindow;
         _SafeStr_4550.findChildByName("filter").caption = "";
         _SafeStr_4550.findChildByName("clear_filter_button").visible = false;
         updateFilterOptions();
         _loc1_ = _SafeStr_4550.findChildByName("place_button") as _SafeCls_2013;
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",startPlacingHandler);
         }
         var _loc2_:_SafeCls_2133 = _SafeStr_4550.findChildByName("preview_image") as _SafeCls_2133;
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_DOWN",startPlacingHandler);
         }
         updatePreview();
         updateState();
         _SafeStr_4755 = true;
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc5_:WindowKeyboardEvent = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            var _loc6_:String = param2.name;
            if("clear_filter_button" === _loc6_)
            {
               _SafeStr_4550.findChildByName("filter").caption = "";
               param2.visible = false;
               update();
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _loc5_ = param1 as WindowKeyboardEvent;
            _loc6_ = param2.name;
            if("filter" === _loc6_)
            {
               _SafeStr_4550.findChildByName("clear_filter_button").visible = param2.caption.length > 0;
               if(_loc5_.keyCode == 27)
               {
                  param2.caption = "";
                  _SafeStr_4550.findChildByName("clear_filter_button").visible = false;
                  update();
               }
               else if(_loc5_.keyCode == 13)
               {
                  update();
               }
            }
         }
         else if(param1.type == "WE_SELECTED")
         {
            switch(param2.name)
            {
               case "filter.options":
                  if(!_ignoreTypeFilterEvents)
                  {
                     _loc3_ = getSelectedTypeFilter(param2 as _SafeCls_2308);
                     if(_loc3_ != _SafeStr_5811)
                     {
                        _SafeStr_5811 = _loc3_;
                        update();
                     }
                  }
                  break;
               case "filter.rarity":
                  if(!_ignoreRarityFilterEvents)
                  {
                     _loc4_ = getSelectedRarityFilter(param2 as _SafeCls_2308);
                     if(_loc4_ != _SafeStr_6062)
                     {
                        _SafeStr_6062 = _loc4_;
                        update();
                     }
                  }
            }
         }
      }
      
      private function updateFilterOptions() : void
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_5476 = getAvailableTypeFilterIds();
         if(_SafeStr_5476.indexOf(_SafeStr_5811) == -1)
         {
            _SafeStr_5811 = -1;
         }
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_4570.controller.localization.getLocalization("inventory.pets.filter.type.all","All types"));
         _loc2_ = 1;
         while(_loc2_ < _SafeStr_5476.length)
         {
            _loc1_.push(getPetTypeLabel(int(_SafeStr_5476[_loc2_])));
            _loc2_++;
         }
         _ignoreTypeFilterEvents = true;
         try
         {
            _loc3_.populate(_loc1_);
            _loc3_.selection = Math.max(0,_SafeStr_5476.indexOf(_SafeStr_5811));
         }
         finally
         {
            _ignoreTypeFilterEvents = false;
         }
         updateRarityFilterOptions();
      }
      
      private function updateRarityFilterOptions() : void
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.rarity") as _SafeCls_2308;
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_5605 = getAvailableRarityFilterIds();
         if(_SafeStr_5605.indexOf(_SafeStr_6062) == -1)
         {
            _SafeStr_6062 = -1;
         }
         var _loc1_:Array = [];
         for each(var _loc4_ in _SafeStr_5605)
         {
            _loc1_.push(getRarityFilterLabel(_loc4_));
         }
         _ignoreRarityFilterEvents = true;
         try
         {
            _loc2_ = isRarityFilterEnabled() ? _SafeStr_6062 : -1;
            _loc3_.populate(_loc1_);
            _loc3_.selection = Math.max(0,_SafeStr_5605.indexOf(_loc2_));
         }
         finally
         {
            _ignoreRarityFilterEvents = false;
         }
         if(isRarityFilterEnabled())
         {
            _loc3_.enable();
         }
         else
         {
            _loc3_.disable();
         }
      }
      
      private function getAvailableTypeFilterIds() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:_SafeCls_481 = _SafeStr_4570.pets;
         if(_loc2_ != null)
         {
            for each(var _loc3_ in _loc2_)
            {
               if(_loc1_.indexOf(_loc3_.typeId) == -1)
               {
                  _loc1_.push(_loc3_.typeId);
               }
            }
         }
         _loc1_.sort(16);
         _loc1_.unshift(-1);
         return _loc1_;
      }
      
      private function getAvailableRarityFilterIds() : Array
      {
         var _loc1_:Array = [-1];
         var _loc2_:_SafeCls_481 = _SafeStr_4570.pets;
         if(_loc2_ != null)
         {
            for each(var _loc3_ in _loc2_)
            {
               if(!(_loc3_.typeId != 16 || _loc3_.rarityLevel < 0))
               {
                  if(_loc1_.indexOf(_loc3_.rarityLevel) == -1)
                  {
                     _loc1_.push(_loc3_.rarityLevel);
                  }
               }
            }
         }
         _loc1_.sort(16);
         if(_loc1_.indexOf(-1) > 0)
         {
            _loc1_.splice(_loc1_.indexOf(-1),1);
            _loc1_.unshift(-1);
         }
         return _loc1_;
      }
      
      private function getVisiblePetIds(param1:Array = null) : Array
      {
         var _loc5_:_SafeCls_2577 = null;
         var _loc2_:Array = [];
         var _loc3_:Array = param1 ?? (_SafeStr_4570.pets != null ? _SafeStr_4570.pets.getKeys() : []);
         for each(var _loc4_ in _loc3_)
         {
            _loc5_ = _SafeStr_4570.pets.getValue(_loc4_);
            if(passesFilter(_loc5_))
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      private function passesFilter(param1:_SafeCls_2577) : Boolean
      {
         var _loc2_:String = null;
         var _loc4_:String = null;
         if(param1 == null)
         {
            return false;
         }
         if(_SafeStr_5811 != -1 && param1.typeId != _SafeStr_5811)
         {
            return false;
         }
         if(isRarityFilterEnabled() && _SafeStr_6062 != -1 && param1.rarityLevel != _SafeStr_6062)
         {
            return false;
         }
         var _loc3_:String = getSearchTerm();
         if(_loc3_.length > 0)
         {
            _loc2_ = param1.name != null ? param1.name.toLowerCase() : "";
            _loc4_ = getPetTypeLabel(param1.typeId).toLowerCase();
            if(_loc2_.indexOf(_loc3_) == -1 && _loc4_.indexOf(_loc3_) == -1)
            {
               return false;
            }
         }
         return true;
      }
      
      private function getSearchTerm() : String
      {
         var _loc1_:ITextWindow = _SafeStr_4550.findChildByName("filter") as ITextWindow;
         return _loc1_ != null ? _loc1_.caption.toLowerCase() : "";
      }
      
      private function getSelectedTypeFilter(param1:_SafeCls_2308) : int
      {
         if(param1 == null || _SafeStr_5476 == null || _SafeStr_5476.length == 0)
         {
            return -1;
         }
         var _loc2_:int = param1.selection;
         if(_loc2_ < 0 || _loc2_ >= _SafeStr_5476.length)
         {
            _loc2_ = 0;
         }
         return int(_SafeStr_5476[_loc2_]);
      }
      
      private function getSelectedRarityFilter(param1:_SafeCls_2308) : int
      {
         if(param1 == null || _SafeStr_5605 == null || _SafeStr_5605.length == 0)
         {
            return -1;
         }
         var _loc2_:int = param1.selection;
         if(_loc2_ < 0 || _loc2_ >= _SafeStr_5605.length)
         {
            _loc2_ = 0;
         }
         return int(_SafeStr_5605[_loc2_]);
      }
      
      private function isRarityFilterEnabled() : Boolean
      {
         return _SafeStr_5811 == 16;
      }
      
      private function getRarityFilterLabel(param1:int) : String
      {
         if(param1 == -1)
         {
            return _SafeStr_4570.controller.localization.getLocalization("inventory.pets.filter.rarity.all");
         }
         return String(param1);
      }
      
      private function getPetTypeLabel(param1:int) : String
      {
         return _SafeStr_4570.controller.localization.getLocalization("pet.type." + param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4790 = "_-r1V"
 * @identifier _SafeStr_5211 = "_-L1C"
 * @identifier _SafeStr_5476 = "_-B15"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_5605 = "_-cL"
 * @identifier _SafeStr_5811 = "_-d1h"
 * @identifier _SafeStr_6062 = "_-M1C"
 * @identifier _SafeStr_6499 = "_-P2q"
 * @identifier _SafeStr_8200 = "_-wb"
 * @identifier _SafeStr_10728 = "_-Ub"
 * @identifier _SafeStr_11511 = "_-E2m"
 */
