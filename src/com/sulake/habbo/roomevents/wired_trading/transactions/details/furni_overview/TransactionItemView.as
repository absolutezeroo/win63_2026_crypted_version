package com.sulake.habbo.roomevents.wired_trading.transactions.details.furni_overview
{
   import _SafePkg_3188.ChestItemType;
   import _SafePkg_3188._SafeCls_4229;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views.FurniChestItemView;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views.FurniChestView;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views._SafeCls_4478;
   import com.sulake.habbo.roomevents.wired_trading.transactions.details.WiredTransactionDetailsController;
   
   public class TransactionItemView implements _SafeCls_47, _SafeCls_4478
   {
      
      public static const TYPE_FURNI:int = 0;
      
      public static const _SafeStr_11199:int = 1;
      
      public static const TYPE_INCOMPLETE_DATA:int = 2;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4593:WiredTransactionDetailsController;
      
      private var _count:int;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_5296:ChestItemType;
      
      private var _SafeStr_4860:_SafeCls_4229;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _window:IRegionWindow;
      
      public function TransactionItemView(param1:IRegionWindow, param2:WiredTransactionDetailsController)
      {
         super();
         _window = param1.clone() as IRegionWindow;
         _SafeStr_4593 = param2;
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
      }
      
      public function get window() : IRegionWindow
      {
         return _window;
      }
      
      public function initialize(param1:int, param2:int, param3:ChestItemType) : void
      {
         _count = param1;
         _SafeStr_4778 = param2;
         _SafeStr_5296 = param3;
         if(param3 == null)
         {
            _SafeStr_4860 = null;
         }
         else
         {
            _SafeStr_4860 = new TransactionChestItemWrapper(param3);
         }
         var _loc4_:String = "";
         if(_SafeStr_4778 == 0)
         {
            _loc4_ = FurniChestView.getChestBasedItemName(_SafeStr_4860,_SafeStr_4593.localizationManager,_SafeStr_4593.sessionDataManager);
         }
         else if(_SafeStr_4778 == 1)
         {
            _loc4_ = "${wiredcontracts.element.type.0}";
         }
         else if(_SafeStr_4778 == 2)
         {
            _loc4_ = "${wiredchests.log_details.incomplete_data}";
         }
         _window.toolTipCaption = _loc4_;
         initializeUI();
      }
      
      public function get numItems() : int
      {
         return _count;
      }
      
      private function initializeUI() : void
      {
         FurniChestItemView.initChestBasedIconUI(this,_SafeStr_4860);
         coinsIcon.visible = _SafeStr_4778 == 1;
         incompleteText.visible = _SafeStr_4778 == 2;
         updateUI();
         updateColoring();
      }
      
      public function updateUI() : void
      {
         if(_SafeStr_4778 == 2)
         {
            numberContainer.visible = false;
            incompleteText.fontSize = numItems >= 1000 ? 12 : 16;
            incompleteText.text = "+" + numItems;
         }
         else if(numItems > 1)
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
         focusOutline.visible = false;
         border.color = _SafeStr_5943 ? FurniChestItemView._SafeStr_10259 : FurniChestItemView.NOT_HOVERED_COLOR;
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
      
      public function recycle() : void
      {
         _SafeStr_5943 = false;
         _count = 0;
         _SafeStr_5296 = null;
      }
      
      public function get chestBasedItemSample() : _SafeCls_4229
      {
         return _SafeStr_4860;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_5943 = false;
         _count = null;
         _SafeStr_5296 = null;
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
      
      public function get coinsIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("coins_icon") as IStaticBitmapWrapperWindow;
      }
      
      public function get incompleteText() : ITextWindow
      {
         return _window.findChildByName("incomplete_text") as ITextWindow;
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
 * @identifier _SafeCls_4229 = "_-Z2k"
 * @identifier _SafeCls_4478 = "_-a1c"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4860 = "_-r1m"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_10259 = "_-ba"
 * @identifier _SafeStr_11199 = "_-iY"
 */
