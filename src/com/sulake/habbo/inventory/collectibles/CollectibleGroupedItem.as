package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_2726._SafeCls_3102;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class CollectibleGroupedItem
   {
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _SafeStr_7286:RenderableTradeNftItem;
      
      private var _SafeStr_4754:_SafeCls_481;
      
      private var _SafeStr_7496:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _isUnseen:Boolean;
      
      private var _SafeStr_4570:CollectiblesModel;
      
      private var _name:String;
      
      public function CollectibleGroupedItem(param1:_SafeCls_3102, param2:Vector.<Number>, param3:CollectiblesModel)
      {
         super();
         _SafeStr_7286 = new RenderableTradeNftItem(param1);
         _SafeStr_4754 = new _SafeCls_481();
         for each(var _loc4_ in param2)
         {
            _SafeStr_4754.add(_loc4_,false);
         }
         _SafeStr_4570 = param3;
         _isUnseen = false;
         this.isSelected = false;
         var _loc5_:XmlAsset = _SafeStr_4570.controller.assets.getAssetByName("inventory_thumb_nft_xml") as XmlAsset;
         if(_loc5_ == null || _loc5_.content == null)
         {
            return;
         }
         _window = _SafeStr_4570.controller.windowManager.buildFromXML(_loc5_.content as XML) as _SafeCls_1828;
         _window.procedure = itemEventProc;
         _SafeStr_5584 = _window.findChildByTag("BG_COLOR");
         _name = _SafeStr_4570.controller.catalog.collectorHub.getProductName(_SafeStr_7286);
         unlockedAssetCountChanged();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function initializeImage() : void
      {
         (nftIconWidget.widget as _SafeCls_3194).productInfo = _SafeStr_7286;
         _SafeStr_4755 = true;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_4755;
      }
      
      public function get item() : _SafeCls_3102
      {
         return _SafeStr_7286.item;
      }
      
      public function addAssetId(param1:Number) : void
      {
         _SafeStr_4754.add(param1,false);
         unlockedAssetCountChanged();
      }
      
      public function get assetIds() : Array
      {
         return _SafeStr_4754.getKeys();
      }
      
      public function pop(param1:int) : Vector.<Number>
      {
         var _loc2_:Boolean = false;
         var _loc3_:Vector.<Number> = new Vector.<Number>();
         for each(var _loc4_ in _SafeStr_4754.getKeys())
         {
            _loc2_ = _SafeStr_4754.getValue(_loc4_);
            if(!_loc2_)
            {
               _loc3_.push(_loc4_);
            }
            if(_loc3_.length >= param1)
            {
               break;
            }
         }
         return _loc3_;
      }
      
      public function removeAssetId(param1:Number) : Boolean
      {
         if(_SafeStr_4754.hasKey(param1))
         {
            _SafeStr_4754.remove(param1);
            unlockedAssetCountChanged();
            return true;
         }
         return false;
      }
      
      public function hasAsset(param1:Number, param2:Boolean = false) : Boolean
      {
         var _loc3_:Boolean = false;
         if(_SafeStr_4754.hasKey(param1))
         {
            _loc3_ = _SafeStr_4754.getValue(param1);
            return _loc3_ == param2;
         }
         return false;
      }
      
      public function lockAsset(param1:Number, param2:Boolean = false) : Boolean
      {
         if(!_SafeStr_4754.hasKey(param1))
         {
            return false;
         }
         var _loc3_:Boolean = _SafeStr_4754.getValue(param1);
         if(_loc3_ && param2)
         {
            _SafeStr_4754.remove(param1);
            _SafeStr_4754.add(param1,false);
            unlockedAssetCountChanged();
            return true;
         }
         if(!_loc3_ && !param2)
         {
            _SafeStr_4754.remove(param1);
            _SafeStr_4754.add(param1,true);
            unlockedAssetCountChanged();
            return true;
         }
         return false;
      }
      
      public function unlockAll() : void
      {
         var _loc2_:Boolean = false;
         for each(var _loc1_ in _SafeStr_4754.getKeys())
         {
            if(_SafeStr_4754.getValue(_loc1_))
            {
               _SafeStr_4754.remove(_loc1_);
               _SafeStr_4754.add(_loc1_,false);
               _loc2_ = true;
            }
         }
         if(_loc2_)
         {
            unlockedAssetCountChanged();
         }
      }
      
      public function get amount() : int
      {
         return _SafeStr_4754.length;
      }
      
      private function unlockedAssetCountChanged() : void
      {
         var _loc2_:int = unlockedAssetCount;
         numberContainer.visible = _loc2_ > 1;
         numberText.caption = String(_loc2_);
         var _loc1_:Number = _loc2_ == 0 ? 0.2 : 1;
         (nftIconWidget.widget as _SafeCls_3194).blend = _loc1_;
      }
      
      public function get unlockedAssetCount() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_4754.getValues())
         {
            if(!_loc2_)
            {
               _loc1_ += 1;
            }
         }
         return _loc1_;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7496)
         {
            _SafeStr_4570.setSelected(null);
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_7496;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function itemEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         switch(param1.type)
         {
            case "WME_CLICK":
               _SafeStr_4570.setSelected(this);
               break;
            case "WME_DOUBLE_CLICK":
               _SafeStr_4570.requestAddTrading(this,1);
         }
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_7496 = param1;
         if(_SafeStr_5584 == null || _window == null)
         {
            return;
         }
         _SafeStr_5584.color = _isUnseen ? 10275685 : 13421772;
         _window.findChildByName("outline").visible = param1;
      }
      
      public function set isUnseen(param1:Boolean) : void
      {
         if(_isUnseen != param1)
         {
            _isUnseen = param1;
            this.isSelected = _SafeStr_7496;
         }
      }
      
      public function removeIntervalProcedure() : void
      {
         if(_window)
         {
            _window.procedure = null;
         }
      }
      
      protected function get nftIconWidget() : _SafeCls_2270
      {
         return _window.findChildByName("nft_icon") as _SafeCls_2270;
      }
      
      protected function get numberContainer() : _SafeCls_1828
      {
         return _window.findChildByName("number_container") as _SafeCls_1828;
      }
      
      protected function get numberText() : ITextWindow
      {
         return _window.findChildByName("number") as ITextWindow;
      }
      
      public function get renderableItem() : RenderableTradeNftItem
      {
         return _SafeStr_7286;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4754 = "_-Ho"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_7286 = "_-11M"
 * @identifier _SafeStr_7496 = "_-Sx"
 */
