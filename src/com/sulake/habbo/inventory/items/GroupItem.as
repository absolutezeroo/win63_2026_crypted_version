package com.sulake.habbo.inventory.items
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.utils._SafeCls_2279;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.window.widgets.ILimitedItemGridOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemGridOverlayWidget;
   import com.sulake.habbo.window.widgets._SafeCls_3112;
   import flash.display.BitmapData;
   
   public class GroupItem implements _SafeCls_1739
   {
      
      private static const THUMB_WINDOW_LAYOUT:String = "inventory_thumb_xml";
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      public static const THUMB_BLEND_ITEMS_AVAILABLE:Number = 1;
      
      public static const THUMB_BLEND_ITEMS_NOT_AVAILABLE:Number = 0.2;
      
      protected var _items:_SafeCls_481;
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_4570:FurniModel;
      
      private var _SafeStr_4778:int;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_6301:Boolean;
      
      private var _selected:Boolean;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_7590:Number;
      
      private var _SafeStr_5489:int = 0;
      
      private var _SafeStr_5528:BitmapData;
      
      private var _SafeStr_7581:int;
      
      private var _SafeStr_6290:Boolean;
      
      private var _SafeStr_7050:Boolean;
      
      private var _holdImageInit:Boolean;
      
      private var _icon:BitmapData;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _hasUnseenItems:Boolean;
      
      private var _SafeStr_5609:Boolean;
      
      private var _SafeStr_8317:String = "center";
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _name:String = "";
      
      private var _description:String = "";
      
      private var _SafeStr_6599:int = -1;
      
      private var _SafeStr_5899:int = -1;
      
      private var _furniDataCache:_SafeCls_2302 = null;
      
      public function GroupItem(param1:FurniModel, param2:int, param3:int, param4:IRoomEngine, param5:Boolean, param6:IStuffData, param7:Number, param8:BitmapData, param9:Boolean, param10:String)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_4778 = param2;
         _roomEngine = param4;
         _SafeStr_7050 = param5;
         _items = new _SafeCls_481();
         _SafeStr_4689 = param3;
         _SafeStr_6565 = param6;
         _SafeStr_7590 = param7;
         _SafeStr_8317 = param10;
         _icon = param8;
         _holdImageInit = param9;
         switch(_SafeStr_4689 - 2)
         {
            case 0:
               _name = _SafeStr_4570.controller.localization.getLocalization("inventory.furni.item.wallpaper.name");
               _description = _SafeStr_4570.controller.localization.getLocalization("inventory.furni.item.wallpaper.desc");
               break;
            case 1:
               _name = _SafeStr_4570.controller.localization.getLocalization("inventory.furni.item.floor.name");
               _description = _SafeStr_4570.controller.localization.getLocalization("inventory.furni.item.floor.desc");
               break;
            case 2:
               _name = _SafeStr_4570.controller.localization.getLocalization("inventory.furni.item.landscape.name");
               _description = _SafeStr_4570.controller.localization.getLocalization("inventory.furni.item.landscape.desc");
         }
         _SafeStr_4570.soundManager.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
      }
      
      public function get isImageInited() : Boolean
      {
         return _SafeStr_4755 && _SafeStr_6290;
      }
      
      public function get isImageFinished() : Boolean
      {
         return _SafeStr_5489 == -1;
      }
      
      public function get window() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            initWindow();
         }
         if(_window == null)
         {
            return null;
         }
         if(_window.disposed)
         {
            return null;
         }
         return _window;
      }
      
      public function get isLocked() : Boolean
      {
         return _SafeStr_6301;
      }
      
      public function set isLocked(param1:Boolean) : void
      {
         _SafeStr_6301 = param1;
      }
      
      public function get isSelected() : Boolean
      {
         return _selected;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         if(_selected != param1)
         {
            _selected = param1;
            updateSelectionVisual();
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get furniData() : _SafeCls_2302
      {
         if(_furniDataCache != null)
         {
            return _furniDataCache;
         }
         var _loc1_:FurnitureItem = peek();
         if(_loc1_ == null)
         {
            return null;
         }
         var _loc2_:String = _loc1_.isWallItem ? "i" : "s";
         _furniDataCache = _SafeStr_4570.controller.getFurnitureData(_loc1_.type,_loc2_);
         return _furniDataCache;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_5528;
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_5528 = param1;
      }
      
      public function get iconCallbackId() : int
      {
         return _SafeStr_5489;
      }
      
      public function set iconCallbackId(param1:int) : void
      {
         _SafeStr_5489 = param1;
      }
      
      public function get previewCallbackId() : int
      {
         return _SafeStr_7581;
      }
      
      public function set previewCallbackId(param1:int) : void
      {
         _SafeStr_7581 = param1;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_7590;
      }
      
      public function set showRecyclable(param1:Boolean) : void
      {
         if(_SafeStr_7050 != param1)
         {
            _SafeStr_7050 = param1;
            updateRecycleStatusVisual();
         }
      }
      
      public function get hasUnseenItems() : Boolean
      {
         return _hasUnseenItems;
      }
      
      public function set hasUnseenItems(param1:Boolean) : void
      {
         if(_hasUnseenItems != param1)
         {
            _hasUnseenItems = param1;
            updateBackgroundVisual();
         }
      }
      
      public function get alignment() : String
      {
         return _SafeStr_8317;
      }
      
      public function get isWallItem() : Boolean
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.isWallItem : false;
      }
      
      public function get flatId() : int
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.flatId : -1;
      }
      
      public function get isGroupable() : Boolean
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.groupable : true;
      }
      
      public function get isRented() : Boolean
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.isRented : false;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4570.soundManager)
         {
            if(_SafeStr_4570.soundManager.events != null)
            {
               _SafeStr_4570.soundManager.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
         }
         _SafeStr_4570 = null;
         _SafeStr_5584 = null;
         _roomEngine = null;
         if(_items)
         {
            _items.dispose();
            _items = null;
         }
         _SafeStr_6565 = null;
         if(_window)
         {
            _window.dispose();
         }
      }
      
      public function removeIntervalProcedure() : void
      {
         if(_window)
         {
            _window.procedure = null;
         }
      }
      
      public function initImage(param1:Boolean = true) : Boolean
      {
         var _loc2_:_SafeCls_2163 = null;
         if(_SafeStr_5528 != null)
         {
            return false;
         }
         if(_SafeStr_6290)
         {
            return false;
         }
         if(isWallItem)
         {
            _loc2_ = _roomEngine.getWallItemIcon(_SafeStr_4778,this,_SafeStr_6565.getLegacyString());
         }
         else
         {
            _loc2_ = _roomEngine.getFurnitureIcon(_SafeStr_4778,this,String(_SafeStr_7590),_SafeStr_6565);
         }
         if(_loc2_.id > 0)
         {
            if(param1)
            {
               setLoadingImage(_loc2_.data);
            }
            _SafeStr_5489 = _loc2_.id;
         }
         else
         {
            setFinalImage(_loc2_.data);
            _SafeStr_5489 = -1;
         }
         _SafeStr_6290 = true;
         return _loc2_.id > 0;
      }
      
      public function push(param1:FurnitureItem, param2:Boolean = false) : void
      {
         var _loc3_:FurnitureItem = _items.getValue(param1.id);
         if(_loc3_ == null)
         {
            _items.add(param1.id,param1);
         }
         else
         {
            _loc3_.locked = false;
         }
         updateItemCountVisual();
         updateSelectionVisual();
         updateRentStateVisual();
         if(_name == null || _name.length == 0)
         {
            _name = getFurniItemName();
         }
         if(_description == null || _description.length == 0)
         {
            _description = getFurniItemDesc();
         }
         if(param2 != _hasUnseenItems)
         {
            _hasUnseenItems = param2;
            updateBackgroundVisual();
         }
      }
      
      public function unshift(param1:FurnitureItem) : void
      {
         var _loc2_:FurnitureItem = _items.getValue(param1.id);
         if(_loc2_ == null)
         {
            _items.unshift(param1.id,param1);
         }
         else
         {
            _loc2_.locked = false;
         }
         updateAllThumbDataVisuals();
      }
      
      public function pop() : FurnitureItem
      {
         var _loc1_:FurnitureItem = null;
         if(_items.length > 0)
         {
            _loc1_ = _items.getWithIndex(_items.length - 1) as FurnitureItem;
            _items.remove(_loc1_.id);
         }
         updateAllThumbDataVisuals();
         return _loc1_;
      }
      
      public function peek() : FurnitureItem
      {
         var _loc1_:FurnitureItem = null;
         if(_items.length > 0)
         {
            _loc1_ = _items.getWithIndex(_items.length - 1) as FurnitureItem;
         }
         return _loc1_;
      }
      
      public function getAt(param1:int) : FurnitureItem
      {
         return _items.getWithIndex(param1);
      }
      
      public function getItemsForTrade(param1:int) : Vector.<_SafeCls_2039>
      {
         var _loc5_:int = 0;
         var _loc2_:FurnitureItem = null;
         var _loc3_:Vector.<_SafeCls_2039> = new Vector.<_SafeCls_2039>();
         var _loc6_:_SafeCls_2039 = getOneForTrade();
         if(_loc6_ == null)
         {
            return _loc3_;
         }
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _items.length)
         {
            if(_loc4_ >= param1)
            {
               break;
            }
            _loc2_ = _items.getWithIndex(_loc5_);
            if(!_loc2_.locked && _loc2_.tradeable && _loc2_.type == _loc6_.type)
            {
               _loc4_++;
               _loc3_.push(_loc2_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function getOneForTrade() : FurnitureItem
      {
         var _loc2_:FurnitureItem = null;
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         if(_SafeStr_5899 >= 0 && _SafeStr_5899 < _items.length)
         {
            _loc2_ = _items.getWithIndex(_SafeStr_5899);
            if(!_loc2_.locked && _loc2_.tradeable)
            {
               return _loc2_;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_);
            if(!_loc1_.locked && _loc1_.tradeable)
            {
               return _loc1_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getOneForRecycle() : FurnitureItem
      {
         var _loc2_:int = 0;
         var _loc1_:FurnitureItem = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc2_);
            if(!_loc1_.locked && _loc1_.recyclable)
            {
               addLockTo(_loc1_.id);
               return _loc1_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getOneForSelling() : FurnitureItem
      {
         var _loc2_:int = 0;
         var _loc1_:FurnitureItem = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc2_);
            if(!_loc1_.locked && _loc1_.sellable)
            {
               return _loc1_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getFurniIds() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _items)
         {
            _loc2_.push(_loc1_.id);
         }
         return _loc2_;
      }
      
      public function getNonRentedFurnitureIds() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _items)
         {
            if(!_loc1_.isRented)
            {
               _loc2_.push(_loc1_.id);
            }
         }
         return _loc2_;
      }
      
      public function lockAllSellable() : Vector.<FurnitureItem>
      {
         var _loc2_:Vector.<FurnitureItem> = new Vector.<FurnitureItem>();
         for each(var _loc1_ in _items.getValues())
         {
            if(_loc1_.sellable && !_loc1_.locked)
            {
               _loc1_.locked = true;
               _loc2_.push(_loc1_);
            }
         }
         updateItemCountVisual();
         return _loc2_;
      }
      
      public function removeLocks(param1:_SafeCls_2279) : void
      {
         var _loc4_:int = 0;
         var _loc2_:FurnitureItem = null;
         var _loc3_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < _items.length)
         {
            _loc2_ = _items.getWithIndex(_loc4_);
            if(param1.contains(_loc2_.id))
            {
               _loc2_.locked = false;
               _loc3_ = true;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            updateItemCountVisual();
            updateRecycleStatusVisual();
         }
      }
      
      public function addLockTo(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:FurnitureItem = null;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc2_ = _items.getWithIndex(_loc3_);
            if(_loc2_.id == param1)
            {
               _loc2_.locked = true;
               updateItemCountVisual();
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function updateLocks(param1:Array) : void
      {
         var _loc5_:Boolean = false;
         var _loc2_:FurnitureItem = null;
         var _loc4_:Boolean = false;
         var _loc3_:int = _items.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _items.getWithIndex(_loc3_);
            _loc4_ = param1.indexOf(_loc2_.ref) >= 0;
            if(_loc2_.locked != _loc4_)
            {
               _loc2_.locked = _loc4_;
               _loc5_ = true;
            }
            _loc3_--;
         }
         if(_loc5_)
         {
            updateItemCountVisual();
         }
      }
      
      public function removeLockFrom(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:FurnitureItem = null;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc2_ = _items.getWithIndex(_loc3_);
            if(_loc2_.id == param1)
            {
               _loc2_.locked = false;
               updateItemCountVisual();
               updateRecycleStatusVisual();
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function removeAllLocks() : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:int = 0;
         var _loc1_:FurnitureItem = null;
         _loc2_ = _items.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _items.getWithIndex(_loc2_);
            if(_loc1_.locked)
            {
               _loc1_.locked = false;
               _loc3_ = true;
            }
            _loc2_--;
         }
         if(_loc3_)
         {
            updateItemCountVisual();
         }
      }
      
      public function getTotalCount() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         if(category == 5)
         {
            _loc2_ = 0;
            _loc3_ = 0;
            while(_loc3_ < _items.length)
            {
               _loc1_ = _items.getWithIndex(_loc3_) as FurnitureItem;
               _loc2_ += int(_loc1_.stuffData.getLegacyString());
               _loc3_++;
            }
            return _loc2_;
         }
         return _items.length;
      }
      
      public function getRecyclableCount() : int
      {
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_) as FurnitureItem;
            if(_loc1_.recyclable && !_loc1_.locked)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getTradeableCount(param1:Boolean = true) : int
      {
         var _loc4_:int = 0;
         var _loc2_:FurnitureItem = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _items.length)
         {
            _loc2_ = _items.getWithIndex(_loc4_) as FurnitureItem;
            if(_loc2_.tradeable && (!param1 || !_loc2_.locked))
            {
               _loc3_++;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function remove(param1:int) : FurnitureItem
      {
         var _loc2_:FurnitureItem = _items.getValue(param1);
         if(_loc2_)
         {
            _items.remove(param1);
            updateAllThumbDataVisuals();
            return _loc2_;
         }
         return null;
      }
      
      public function getItem(param1:int) : FurnitureItem
      {
         return _items.getValue(param1);
      }
      
      public function replaceItem(param1:int, param2:FurnitureItem) : void
      {
         _items.add(param1,param2);
         updateAllThumbDataVisuals();
      }
      
      public function getMinimumItemsToShowCounter() : int
      {
         return 2;
      }
      
      public function getUnlockedCount() : int
      {
         var _loc1_:FurnitureItem = null;
         var _loc3_:int = 0;
         if(category == 5)
         {
            return getTotalCount();
         }
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_);
            if(!_loc1_.locked)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function updateAllThumbDataVisuals() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         updateItemImageVisual();
         updateBackgroundVisual();
         updateItemCountVisual();
         updateRecycleStatusVisual();
         updateSelectionVisual();
         updateRentStateVisual();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         if(_SafeStr_5489 != param1)
         {
            return;
         }
         _SafeStr_5528 = param2;
         updateItemImageVisual();
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setFinalImage(param1:BitmapData) : void
      {
         _SafeStr_5528 = param1;
         _SafeStr_6290 = true;
         _SafeStr_5489 = -1;
         updateItemImageVisual();
      }
      
      private function setLoadingImage(param1:BitmapData) : void
      {
         _SafeStr_5528 = param1;
         _SafeStr_6290 = true;
         updateItemImageVisual();
      }
      
      private function updateRentStateVisual() : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc2_:FurnitureItem = getAt(0);
         var _loc1_:IStaticBitmapWrapperWindow = _window.findChildByName("rent_state") as IStaticBitmapWrapperWindow;
         if(!_loc2_ || !isRented)
         {
            _loc1_.visible = false;
            return;
         }
         _loc1_.visible = isRented;
         var _loc3_:int = _SafeStr_4570.controller.getInteger("purchase.rent.warning_duration_seconds",172800);
         _loc1_.assetUri = !_loc2_.hasRentPeriodStarted ? "inventory_thumb_rent_not_started" : (_loc2_.secondsToExpiration < _loc3_ ? "inventory_thumb_rent_ending" : "inventory_thumb_rent_started");
      }
      
      private function updateItemCountVisual() : void
      {
         var _loc4_:ITextWindow = null;
         if(!_window)
         {
            return;
         }
         var _loc5_:int = getUnlockedCount();
         var _loc1_:Boolean = _loc5_ >= getMinimumItemsToShowCounter();
         var _loc3_:_SafeCls_1728 = _window.findChildByName("number_container");
         _loc3_.visible = _loc1_;
         if(_loc1_)
         {
            _loc4_ = _window.findChildByName("number") as ITextWindow;
            _loc4_.text = String(_loc5_);
         }
         var _loc2_:_SafeCls_2133 = _window.findChildByName("bitmap") as _SafeCls_2133;
         if(_loc5_ <= 0)
         {
            _loc2_.blend = 0.2;
         }
         else
         {
            _loc2_.blend = 1;
         }
      }
      
      private function updateBackgroundVisual() : void
      {
         if(!_window)
         {
            return;
         }
         if(!_SafeStr_5584)
         {
            _SafeStr_5584 = _window.findChildByTag("BG_COLOR");
         }
         _SafeStr_5584.color = _hasUnseenItems ? 10275685 : 13421772;
      }
      
      private function updateSelectionVisual() : void
      {
         if(!_window)
         {
            return;
         }
         _window.findChildByName("outline").visible = isSelected;
      }
      
      private function updateRecycleStatusVisual() : void
      {
         if(!_window)
         {
            return;
         }
         var _loc1_:_SafeCls_1728 = _window.findChildByName("recyclable_container");
         if(_loc1_)
         {
            _loc1_.visible = _SafeStr_7050 && getRecyclableCount() > 0;
         }
      }
      
      private function updateItemImageVisual() : void
      {
         var _loc7_:_SafeCls_2270 = null;
         var _loc2_:ILimitedItemGridOverlayWidget = null;
         var _loc8_:_SafeCls_2270 = null;
         var _loc1_:IRarityItemGridOverlayWidget = null;
         var _loc5_:_SafeCls_3112 = null;
         var _loc6_:IStaticBitmapWrapperWindow = null;
         var _loc3_:String = null;
         if(!_window)
         {
            return;
         }
         if(stuffData.uniqueSerialNumber > 0)
         {
            _loc7_ = _SafeCls_2270(_window.findChildByName("unique_item_overlay_container"));
            _loc2_ = ILimitedItemGridOverlayWidget(_loc7_.widget);
            _loc7_.visible = true;
            _loc2_.serialNumber = stuffData.uniqueSerialNumber;
            _loc2_.animated = true;
            _window.findChildByName("unique_item_background_bitmap").visible = true;
         }
         else if(stuffData.rarityLevel >= 0)
         {
            _loc8_ = _SafeCls_2270(_window.findChildByName("rarity_item_overlay_container"));
            _loc1_ = IRarityItemGridOverlayWidget(_loc8_.widget);
            _loc1_.rarityLevel = stuffData.rarityLevel;
            _loc8_.visible = true;
         }
         else if(_SafeStr_4689 == 25 || _SafeStr_4689 == 24)
         {
            _loc7_ = _SafeCls_2270(_window.findChildByName("chest_overlay_container"));
            _loc5_ = _SafeCls_3112(_loc7_.widget);
            _loc5_.contentsCount = stuffData.contentsCount;
            _loc7_.visible = true;
            _loc6_ = IStaticBitmapWrapperWindow(_window.findChildByName("chest_background_bitmap"));
            _loc3_ = _SafeStr_4689 == 25 ? "gold" : "brown";
            _loc5_.color = _loc3_;
            _loc6_.assetUri = "chest_overlay_" + _loc3_ + "_background";
            _loc6_.visible = true;
         }
         var _loc4_:_SafeCls_2133 = _window.findChildByName("bitmap") as _SafeCls_2133;
         if(_loc4_)
         {
            _loc4_.bitmap = _SafeStr_5528;
         }
      }
      
      private function itemEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:Boolean = false;
         switch(param1.type)
         {
            case "WME_UP":
               _SafeStr_5609 = false;
               _SafeStr_4570.cancelFurniInMover();
               break;
            case "WME_DOWN":
               _SafeStr_4570.removeSelections();
               isSelected = true;
               _SafeStr_5609 = true;
               _SafeStr_4570.updateActionView();
               _SafeStr_4570.categorySelection = this;
               break;
            case "WME_OUT":
               if(!_SafeStr_5609 || _SafeStr_4570.isTradingOpen)
               {
                  return;
               }
               _loc3_ = _SafeStr_4570.requestSelectedFurniPlacement(true);
               if(_loc3_)
               {
                  _SafeStr_5609 = false;
               }
               break;
            case "WME_CLICK":
               _SafeStr_5609 = false;
               break;
            case "WME_DOUBLE_CLICK":
               _SafeStr_4570.requestCurrentActionOnSelection();
               _SafeStr_5609 = false;
         }
      }
      
      private function initWindow() : void
      {
         createWindow();
         if(_icon != null)
         {
            setFinalImage(_icon);
         }
         else if(!_holdImageInit)
         {
            initImage();
         }
         _window.procedure = itemEventProc;
         _window.name = _roomEngine.getFurnitureType(type) + "." + category;
         if(stuffData && stuffData.getLegacyString() != "")
         {
            _window.name += ".s" + stuffData;
         }
         if(!isNaN(extra))
         {
            _window.name += ".e" + extra;
         }
         updateBackgroundVisual();
         updateItemCountVisual();
         updateItemImageVisual();
         updateRecycleStatusVisual();
         updateSelectionVisual();
         updateRentStateVisual();
         _SafeStr_4755 = true;
      }
      
      protected function createWindow() : void
      {
         _window = _SafeStr_4570.createItemWindow("inventory_thumb_xml");
      }
      
      private function getFurniItemName() : String
      {
         var _loc2_:String = null;
         var _loc3_:ISongInfo = null;
         var _loc1_:FurnitureItem = peek();
         if(_loc1_ == null)
         {
            return "";
         }
         switch(_SafeStr_4689 - 6)
         {
            case 0:
               _loc2_ = "poster_" + _loc1_.stuffData.getLegacyString() + "_name";
               break;
            case 2:
               _loc3_ = _SafeStr_4570.soundManager.musicController.getSongInfo(_loc1_.extra);
               if(_loc3_ != null)
               {
                  return _loc3_.name;
               }
               getSongInfo(_loc1_);
               return "";
               break;
            default:
               if(isWallItem)
               {
                  _loc2_ = "wallItem.name." + _loc1_.type;
                  break;
               }
               _loc2_ = "roomItem.name." + _loc1_.type;
         }
         return _SafeStr_4570.controller.localization.getLocalization(_loc2_);
      }
      
      public function isNft() : Boolean
      {
         return className.indexOf("nft_") == 0;
      }
      
      public function get className() : String
      {
         var _loc1_:_SafeCls_2302 = furniData;
         if(_loc1_ == null)
         {
            return "";
         }
         return _loc1_.className;
      }
      
      private function getFurniItemDesc() : String
      {
         var _loc2_:String = null;
         var _loc3_:ISongInfo = null;
         var _loc1_:FurnitureItem = peek();
         if(_loc1_ == null)
         {
            return "";
         }
         switch(_SafeStr_4689 - 6)
         {
            case 0:
               _loc2_ = "poster_" + _loc1_.stuffData.getLegacyString() + "_desc";
               break;
            case 2:
               _loc3_ = _SafeStr_4570.soundManager.musicController.getSongInfo(_loc1_.extra);
               if(_loc3_ != null)
               {
                  return _loc3_.creator;
               }
               getSongInfo(_loc1_);
               return "";
               break;
            default:
               if(isWallItem)
               {
                  _loc2_ = "wallItem.desc." + _loc1_.type;
                  break;
               }
               _loc2_ = "roomItem.desc." + _loc1_.type;
         }
         return _SafeStr_4570.controller.localization.getLocalization(_loc2_);
      }
      
      private function getSongInfo(param1:FurnitureItem) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ISongInfo = null;
         if(param1 == null)
         {
            return;
         }
         _SafeStr_6599 = -1;
         if(param1 != null)
         {
            if(param1.category == 8)
            {
               _loc2_ = param1.extra;
               _loc3_ = _SafeStr_4570.soundManager.musicController.getSongInfo(_loc2_);
               if(_loc3_ == null)
               {
                  _SafeStr_4570.soundManager.musicController.requestSongInfoWithoutSamples(_loc2_);
                  _SafeStr_6599 = _loc2_;
               }
            }
         }
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         if(param1.id == _SafeStr_6599)
         {
            _SafeStr_6599 = -1;
            _name = getFurniItemName();
            _description = getFurniItemDesc();
            if(_SafeStr_4570.getSelectedItem() == this)
            {
               _SafeStr_4570.updateActionView();
            }
         }
      }
      
      public function get selectedItemIndex() : int
      {
         if(_SafeStr_5899 >= _items.length)
         {
            _SafeStr_5899 = Math.max(0,_items.length - 1);
         }
         return _SafeStr_5899;
      }
      
      public function set selectedItemIndex(param1:int) : void
      {
         if(param1 >= _items.length)
         {
            param1 = 0;
         }
         _SafeStr_5899 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2279 = "_-a2J"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3112 = "_-027"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5489 = "_-U2C"
 * @identifier _SafeStr_5528 = "_-a3"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_5609 = "_-Zo"
 * @identifier _SafeStr_5899 = "_-A2Y"
 * @identifier _SafeStr_6290 = "_-U2t"
 * @identifier _SafeStr_6301 = "_-d1C"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6599 = "_-d14"
 * @identifier _SafeStr_7050 = "_-W27"
 * @identifier _SafeStr_7581 = "_-zg"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_8317 = "_-o1l"
 */
