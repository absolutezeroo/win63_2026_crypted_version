package com.sulake.habbo.inventory.bots
{
   import _SafePkg_3095._SafeCls_3143;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BotsView implements IInventoryView, _SafeCls_67
   {
      
      private const STATE_NULL:int = 0;
      
      private const STATE_INITIALIZING:int = 1;
      
      private const STATE_EMPTY:int = 2;
      
      private const STATE_CONTENT:int = 3;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4570:BotsModel;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5211:IItemGridWindow;
      
      private var _roomEngine:IRoomEngine;
      
      private var _avatarRenderer:_SafeCls_581;
      
      private var _gridItems:_SafeCls_481;
      
      private var _SafeStr_4790:BotGridItem;
      
      private var _SafeStr_6499:int = 0;
      
      private var _SafeStr_8200:int;
      
      private var _SafeStr_4755:Boolean = false;
      
      public function BotsView(param1:BotsModel, param2:_SafeCls_63, param3:_SafeCls_76, param4:IRoomEngine, param5:_SafeCls_581)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_5517 = param3;
         _windowManager = param2;
         _roomEngine = param4;
         _avatarRenderer = param5;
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
         _windowManager = null;
         _avatarRenderer = null;
         _roomEngine = null;
         _SafeStr_5517 = null;
         _SafeStr_4570 = null;
         _SafeStr_4550 = null;
         _disposed = true;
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
      
      public function removeItem(param1:int) : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         var _loc2_:BotGridItem = _gridItems.remove(param1) as BotGridItem;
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
      
      public function addItem(param1:_SafeCls_3143) : void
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
         var _loc2_:BotGridItem = new BotGridItem(this,param1,_windowManager,_SafeStr_5517,_SafeStr_4570.isUnseen(param1.id));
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
      
      public function placeItemToRoom(param1:int, param2:Boolean = false) : void
      {
         _SafeStr_4570.placeItemToRoom(param1,param2);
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
      
      public function setSelectedGridItem(param1:BotGridItem) : void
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
         var _loc1_:int = 0;
         if(!_SafeStr_4755)
         {
            return;
         }
         var _loc2_:_SafeCls_481 = _SafeStr_4570.items;
         if(!_SafeStr_4570.isListInitialized())
         {
            _loc1_ = 1;
         }
         else if(!_loc2_ || _loc2_.length == 0)
         {
            _loc1_ = 2;
         }
         else
         {
            _loc1_ = 3;
         }
         if(_SafeStr_6499 == _loc1_)
         {
            return;
         }
         _SafeStr_6499 = _loc1_;
         updateContainerVisibility();
         if(_SafeStr_6499 == 3)
         {
            updateGrid();
            updatePreview();
         }
      }
      
      public function getGridItemImage(param1:_SafeCls_3143) : BitmapData
      {
         return getItemImage(param1,3,false,"h");
      }
      
      public function getItemImage(param1:_SafeCls_3143, param2:int, param3:Boolean, param4:String) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc6_:_SafeCls_1793 = _avatarRenderer.createAvatarImage(param1.figure,param4,param1.gender,this);
         _loc6_.setDirection("full",param2);
         if(param3)
         {
            _loc5_ = _loc6_.getCroppedImage("full");
         }
         else
         {
            _loc5_ = _loc6_.getCroppedImage("head");
         }
         _loc6_.dispose();
         return _loc5_;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(disposed)
         {
            return;
         }
         for each(var _loc2_ in _gridItems)
         {
            if(_loc2_.data.figure == param1)
            {
               _loc2_.setImage(getGridItemImage(_loc2_.data));
            }
         }
      }
      
      private function selectFirst() : void
      {
         if(_gridItems == null || _gridItems.length == 0)
         {
            updatePreview();
            return;
         }
         setSelectedGridItem(_gridItems.getWithIndex(0));
      }
      
      public function selectById(param1:int) : void
      {
         setSelectedGridItem(_gridItems.getValue(param1));
      }
      
      private function updateGrid() : void
      {
         var _loc4_:int = 0;
         var _loc3_:BotGridItem = null;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         var _loc1_:Array = _gridItems.getKeys();
         var _loc2_:Array = _SafeStr_4570.items ? _SafeStr_4570.items.getKeys() : [];
         _SafeStr_5211.lock();
         for each(_loc4_ in _loc1_)
         {
            if(_loc2_.indexOf(_loc4_) == -1)
            {
               removeItem(_loc4_);
            }
         }
         for each(_loc4_ in _loc2_)
         {
            if(_loc1_.indexOf(_loc4_) == -1)
            {
               addItem(_SafeStr_4570.items.getValue(_loc4_));
            }
            _loc3_ = _gridItems.getValue(_loc4_);
            _loc3_.setUnseen(_SafeStr_4570.isUnseen(_loc4_));
         }
         _SafeStr_5211.unlock();
      }
      
      private function startPlacingHandler(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4790 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3143 = _SafeStr_4790.data;
         if(_loc2_ == null)
         {
            return;
         }
         placeItemToRoom(_loc2_.id);
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
      }
      
      private function updateContainerVisibility() : void
      {
         if(_SafeStr_4570.controller.currentCategoryId != "bots")
         {
            return;
         }
         var _loc1_:_SafeCls_1828 = _SafeStr_4570.controller.view.loadingContainer;
         var _loc3_:_SafeCls_1828 = _SafeStr_4570.controller.view.emptyContainer;
         var _loc4_:_SafeCls_1728 = _SafeStr_4550.findChildByName("grid");
         var _loc2_:_SafeCls_1728 = _SafeStr_4550.findChildByName("preview_container");
         switch(_SafeStr_6499 - 1)
         {
            case 0:
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               if(_loc3_)
               {
                  _loc3_.visible = false;
               }
               _loc4_.visible = false;
               _loc2_.visible = false;
               break;
            case 1:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc3_)
               {
                  _loc3_.visible = true;
               }
               _loc4_.visible = false;
               _loc2_.visible = false;
               break;
            case 2:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc3_)
               {
                  _loc3_.visible = false;
               }
               _loc4_.visible = true;
               _loc2_.visible = true;
         }
      }
      
      private function updatePreview(param1:BotGridItem = null) : void
      {
         var _loc3_:BitmapData = null;
         var _loc11_:String = null;
         var _loc13_:String = null;
         var _loc10_:Boolean = false;
         var _loc4_:_SafeCls_3143 = null;
         var _loc5_:BitmapData = null;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         _SafeStr_8200 = -1;
         if(param1 == null || param1.data == null)
         {
            _loc3_ = new BitmapData(1,1);
            _loc11_ = "";
            _loc13_ = "";
            _loc10_ = false;
         }
         else
         {
            _loc4_ = param1.data;
            _loc11_ = _loc4_.name;
            _loc13_ = _loc4_.motto;
            _loc3_ = getItemImage(_loc4_,4,true,"h");
            _loc10_ = true;
         }
         var _loc9_:_SafeCls_2133 = _SafeStr_4550.findChildByName("preview_image") as _SafeCls_2133;
         if(_loc9_ != null)
         {
            _loc5_ = new BitmapData(_loc9_.width,_loc9_.height);
            _loc5_.fillRect(_loc5_.rect,0);
            _loc5_.copyPixels(_loc3_,_loc3_.rect,new Point(_loc5_.width / 2 - _loc3_.width / 2,_loc5_.height / 2 - _loc3_.height / 2));
            _loc9_.bitmap = _loc5_;
         }
         _loc3_.dispose();
         var _loc6_:ITextWindow = _SafeStr_4550.findChildByName("bot_name") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc11_;
         }
         _loc6_ = _SafeStr_4550.findChildByName("bot_description") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc13_;
         }
         var _loc8_:Boolean = false;
         var _loc12_:Boolean = false;
         if(_SafeStr_4570.roomSession != null)
         {
            _loc8_ = _SafeStr_4570.roomSession.areBotsAllowed;
            _loc12_ = _SafeStr_4570.roomSession.isRoomOwner;
         }
         var _loc2_:String = "";
         if(!_loc12_)
         {
            if(_loc8_)
            {
               _loc2_ = "${inventory.bots.allowed}";
            }
            else
            {
               _loc2_ = "${inventory.bots.forbidden}";
            }
         }
         _loc6_ = _SafeStr_4550.findChildByName("preview_info") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc2_;
         }
         var _loc7_:_SafeCls_2013 = _SafeStr_4550.findChildByName("place_button") as _SafeCls_2013;
         if(_loc7_ != null)
         {
            if(_loc10_ && (_loc12_ || _loc8_))
            {
               _loc7_.enable();
            }
            else
            {
               _loc7_.disable();
            }
         }
      }
      
      private function addUnseenItemSymbols() : void
      {
      }
      
      private function init() : void
      {
         var _loc1_:_SafeCls_2013 = null;
         _SafeStr_4550 = _SafeStr_4570.controller.view.getView("bots");
         _SafeStr_4550.visible = false;
         _SafeStr_4550.procedure = windowEventHandler;
         addUnseenItemSymbols();
         _SafeStr_5211 = _SafeStr_4550.findChildByName("grid") as IItemGridWindow;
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
         selectFirst();
         _SafeStr_4755 = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4790 = "_-r1V"
 * @identifier _SafeStr_5211 = "_-L1C"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_6499 = "_-P2q"
 * @identifier _SafeStr_8200 = "_-wb"
 */
