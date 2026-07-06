package com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views
{
   import _SafePkg_3188.ChestStorage;
   import _SafePkg_3188._SafeCls_4229;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.window.widgets.ILimitedItemGridOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemGridOverlayWidget;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class FurniChestItemView implements _SafeCls_47, _SafeCls_4478
   {
      
      public static var NOT_HOVERED_COLOR:uint = 13355979;
      
      public static var _SafeStr_10259:uint = 14079702;
      
      private var _disposed:Boolean;
      
      private var _storages:Vector.<ChestStorage>;
      
      private var _SafeStr_6233:FurniChestView;
      
      private var _active:Boolean = false;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _window:IRegionWindow;
      
      public function FurniChestItemView(param1:IRegionWindow)
      {
         super();
         _window = param1.clone() as IRegionWindow;
         _window.addEventListener("WME_CLICK",onClick);
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
      }
      
      public static function initChestBasedIconUI(param1:_SafeCls_4478, param2:_SafeCls_4229) : void
      {
         var _loc5_:ILimitedItemGridOverlayWidget = null;
         var _loc7_:int = 0;
         var _loc4_:IRarityItemGridOverlayWidget = null;
         if(param2 == null)
         {
            param1.ltdBackgroundBitmap.visible = false;
            param1.ltdOverlayWidget.visible = false;
            param1.rarityOverlayWidget.visible = false;
            param1.furniIcon.visible = false;
            return;
         }
         param1.furniIcon.visible = true;
         var _loc6_:IStuffData = param2.stuffData;
         var _loc8_:Boolean = _loc6_.uniqueSerialNumber > 0;
         param1.ltdBackgroundBitmap.visible = _loc8_;
         param1.ltdOverlayWidget.visible = _loc8_;
         if(_loc8_)
         {
            _loc5_ = param1.ltdOverlayWidget.widget as ILimitedItemGridOverlayWidget;
            _loc5_.serialNumber = _loc6_.uniqueSerialNumber;
            _loc5_.seriesSize = _loc6_.uniqueSeriesSize;
         }
         var _loc3_:Boolean = param2.specialType == 19;
         param1.rarityOverlayWidget.visible = _loc3_;
         if(_loc3_)
         {
            _loc7_ = _loc6_.rarityLevel;
            _loc4_ = param1.rarityOverlayWidget.widget as IRarityItemGridOverlayWidget;
            _loc4_.rarityLevel = _loc7_;
         }
         var _loc9_:_SafeCls_3194 = param1.furniIcon.widget as _SafeCls_3194;
         _loc9_.productInfo = new ChestItemTypeRenderableWrapper(param2.type);
      }
      
      public function get window() : IRegionWindow
      {
         return _window;
      }
      
      public function initialize(param1:FurniChestView, param2:Vector.<ChestStorage>) : void
      {
         _SafeStr_6233 = param1;
         _storages = param2;
         initializeUI();
      }
      
      public function get numItems() : int
      {
         return _storages.length == 0 ? 0 : _storages.length;
      }
      
      public function peek() : ChestStorage
      {
         return _storages.length == 0 ? null : _storages[0];
      }
      
      public function remove(param1:ChestStorage) : void
      {
         var _loc2_:int = _storages.indexOf(param1);
         if(_loc2_ != -1)
         {
            _storages.removeAt(_loc2_);
         }
         updateUI();
      }
      
      public function add(param1:ChestStorage) : void
      {
         _storages.push(param1);
         updateUI();
      }
      
      private function initializeUI() : void
      {
         var _loc1_:ChestStorage = peek();
         if(_loc1_ == null)
         {
            return;
         }
         initChestBasedIconUI(this,_loc1_);
         updateUI();
         updateColoring();
      }
      
      public function updateUI() : void
      {
         if(numItems > 1)
         {
            numberContainer.visible = true;
            furniQuantity.text = String(numItems);
         }
         else
         {
            numberContainer.visible = false;
         }
      }
      
      public function updateColoring() : void
      {
         focusOutline.visible = _active;
         border.color = _SafeStr_5943 ? _SafeStr_10259 : NOT_HOVERED_COLOR;
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateColoring();
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateColoring();
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6233 != null)
         {
            _SafeStr_6233.selectItemView(this);
         }
      }
      
      public function activate() : void
      {
         _active = true;
         updateColoring();
      }
      
      public function deactivate() : void
      {
         _active = false;
         updateColoring();
      }
      
      public function recycle() : void
      {
         _storages = null;
         _active = false;
         _SafeStr_5943 = false;
         _SafeStr_6233 = null;
      }
      
      public function get chestBasedItemSample() : _SafeCls_4229
      {
         return peek();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _storages = null;
         _window.dispose();
         _window = null;
         _active = false;
         _SafeStr_5943 = false;
         _SafeStr_6233 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get border() : _SafeCls_2254
      {
         return _window.findChildByName("border") as _SafeCls_2254;
      }
      
      private function get focusOutline() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("outline_focus") as IStaticBitmapWrapperWindow;
      }
      
      public function get ltdBackgroundBitmap() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("unique_item_background_bitmap") as IStaticBitmapWrapperWindow;
      }
      
      public function get furniIcon() : _SafeCls_2270
      {
         return _window.findChildByName("furni_icon") as _SafeCls_2270;
      }
      
      private function get numberContainer() : _SafeCls_1828
      {
         return _window.findChildByName("number_container") as _SafeCls_1828;
      }
      
      private function get furniQuantity() : ITextWindow
      {
         return _window.findChildByName("furni_quantity") as ITextWindow;
      }
      
      public function get ltdOverlayWidget() : _SafeCls_2270
      {
         return _window.findChildByName("unique_item_overlay_container") as _SafeCls_2270;
      }
      
      public function get rarityOverlayWidget() : _SafeCls_2270
      {
         return _window.findChildByName("rarity_item_overlay_container") as _SafeCls_2270;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafeCls_4229 = "_-Z2k"
 * @identifier _SafeCls_4478 = "_-a1c"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6233 = "_-V1z"
 * @identifier _SafeStr_10259 = "_-ba"
 */
