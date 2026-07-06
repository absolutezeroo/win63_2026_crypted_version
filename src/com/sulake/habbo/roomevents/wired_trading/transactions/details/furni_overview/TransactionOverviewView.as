package com.sulake.habbo.roomevents.wired_trading.transactions.details.furni_overview
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.roomevents.wired_trading.transactions.details.*;
   
   public class TransactionOverviewView implements _SafeCls_47
   {
      
      private static var ITEM_POOL_MAX_SIZE:int = 15;
      
      private var _SafeStr_5968:Vector.<TransactionItemView> = new Vector.<TransactionItemView>();
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5744:WiredTransactionDetailsController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6180:IRegionWindow;
      
      private var _SafeStr_5753:Vector.<TransactionItemView>;
      
      public function TransactionOverviewView(param1:WiredTransactionDetailsController, param2:_SafeCls_1828)
      {
         super();
         _SafeStr_5744 = param1;
         _window = param2;
         _SafeStr_6180 = itemGrid.removeGridItemAt(0) as IRegionWindow;
      }
      
      public function clear() : void
      {
         itemGrid.removeGridItems();
         for each(var _loc1_ in _SafeStr_5753)
         {
            recycleView(_loc1_);
         }
         _SafeStr_5753 = new Vector.<TransactionItemView>();
      }
      
      public function itemsInitialize(param1:int, param2:_SafeCls_481, param3:int, param4:Boolean) : void
      {
         var _loc9_:TransactionItemView = null;
         var _loc6_:int = 0;
         var _loc7_:TransactionItemView = null;
         var _loc12_:int = 0;
         var _loc8_:TransactionItemView = null;
         clear();
         var _loc10_:Vector.<TransactionItemView> = new Vector.<TransactionItemView>();
         if(param1 != 0)
         {
            _loc9_ = claimView(param1,1);
            _loc10_.push(_loc9_);
         }
         var _loc11_:int = 0;
         for each(var _loc5_ in param2.getKeys())
         {
            _loc6_ = int(param2[_loc5_]);
            _loc7_ = claimView(param2.getValue(_loc5_),0,_loc5_);
            _loc11_ += _loc6_;
            if(_loc7_ != null)
            {
               _loc10_.push(_loc7_);
            }
         }
         if(param4 && _loc11_ < param3)
         {
            _loc12_ = param3 - _loc11_;
            _loc8_ = claimView(_loc12_,2);
            _loc10_.push(_loc8_);
         }
         _SafeStr_5753 = _loc10_;
         updateGrid();
      }
      
      public function updateGrid() : void
      {
         var _loc1_:int = 0;
         itemGrid.removeGridItems();
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_5753.length)
         {
            itemGrid.addGridItem(_SafeStr_5753[_loc1_].window);
            _loc1_++;
         }
         emptyText.visible = itemGrid.numGridItems == 0;
      }
      
      private function claimView(param1:int, param2:int, param3:ChestItemType = null) : TransactionItemView
      {
         var _loc4_:TransactionItemView = null;
         if(_SafeStr_5968.length > 0)
         {
            _loc4_ = _SafeStr_5968.pop();
         }
         else
         {
            _loc4_ = new TransactionItemView(_SafeStr_6180,_SafeStr_5744);
         }
         _loc4_.initialize(param1,param2,param3);
         return _loc4_;
      }
      
      private function recycleView(param1:TransactionItemView) : void
      {
         if(_SafeStr_5968.length < ITEM_POOL_MAX_SIZE)
         {
            param1.recycle();
            _SafeStr_5968.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window = null;
         _SafeStr_6180.dispose();
         _SafeStr_6180 = null;
         for each(var _loc2_ in _SafeStr_5753)
         {
            recycleView(_loc2_);
         }
         _SafeStr_5753 = null;
         for each(var _loc1_ in _SafeStr_5968)
         {
            _loc1_.dispose();
         }
         _SafeStr_5968 = null;
         _SafeStr_5744 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get itemGrid() : IScrollableGridWindow
      {
         return _window.findChildByName("item_grid") as IScrollableGridWindow;
      }
      
      private function get emptyText() : ITextWindow
      {
         return _window.findChildByName("empty_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_5744 = "_-po"
 * @identifier _SafeStr_5753 = "_-R1W"
 * @identifier _SafeStr_5968 = "_-k1B"
 * @identifier _SafeStr_6180 = "_-h1C"
 */
