package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_2699;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   
   public class ColorGridCtrl
   {
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _SafeStr_7580:_SafeCls_1828;
      
      private var _parentCallback:Function;
      
      private var _SafeStr_5941:Vector.<_SafeCls_2699>;
      
      private var _SafeStr_5334:IItemGridWindow;
      
      private var _SafeStr_5635:int = -1;
      
      private var _SafeStr_6619:BitmapData;
      
      private var _SafeStr_5237:BitmapData;
      
      private var _SafeStr_6799:BitmapData;
      
      private var _disposed:Boolean = false;
      
      public function ColorGridCtrl(param1:HabboGroupsManager, param2:Function)
      {
         super();
         _SafeStr_4571 = param1;
         _parentCallback = param2;
      }
      
      public function get selectedColorIndex() : int
      {
         return _SafeStr_5635;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_5941 != null && _SafeStr_5334 != null;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_5334)
            {
               _SafeStr_5334.destroyGridItems();
               _SafeStr_5334 = null;
            }
            if(_SafeStr_5237)
            {
               _SafeStr_5237.dispose();
               _SafeStr_5237 = null;
            }
            if(_SafeStr_6799)
            {
               _SafeStr_6799.dispose();
               _SafeStr_6799 = null;
            }
            if(_SafeStr_5237)
            {
               _SafeStr_5237.dispose();
               _SafeStr_5237 = null;
            }
            if(_SafeStr_6619)
            {
               _SafeStr_6619.dispose();
               _SafeStr_6619 = null;
            }
            _SafeStr_4571 = null;
            _SafeStr_7580 = null;
            _disposed = true;
         }
      }
      
      public function createAndAttach(param1:_SafeCls_1828, param2:String, param3:Vector.<_SafeCls_2699>) : void
      {
         var _loc4_:_SafeCls_1828 = null;
         if(_SafeStr_5334 != null || param1 == null || param2 == null || param3 == null)
         {
            return;
         }
         _SafeStr_7580 = param1;
         _SafeStr_5941 = param3;
         _SafeStr_5334 = _SafeStr_7580.findChildByName(param2) as IItemGridWindow;
         _SafeStr_5237 = getBitmap("color_chooser_bg");
         _SafeStr_6799 = getBitmap("color_chooser_fg");
         _SafeStr_6619 = getBitmap("color_chooser_selected");
         for each(var _loc5_ in _SafeStr_5941)
         {
            _loc4_ = _SafeStr_4571.getXmlWindow("badge_color_item") as _SafeCls_1828;
            _loc4_.procedure = onClick;
            _loc4_.background = true;
            _loc4_.color = 4290689957;
            _loc4_.width = _SafeStr_5237.width;
            _loc4_.height = _SafeStr_5237.height;
            setGridItemBitmap(_loc4_,"background",_SafeStr_5237,true,null);
            setGridItemBitmap(_loc4_,"foreground",_SafeStr_6799,true,_loc5_);
            setGridItemBitmap(_loc4_,"selected",_SafeStr_6619,false,null);
            _SafeStr_5334.addGridItem(_loc4_);
         }
      }
      
      private function setGridItemBitmap(param1:_SafeCls_1828, param2:String, param3:BitmapData, param4:Boolean, param5:_SafeCls_2699 = null) : void
      {
         var _loc7_:BitmapData = null;
         var _loc6_:_SafeCls_2133 = param1.findChildByName(param2) as _SafeCls_2133;
         if(_loc6_ != null)
         {
            _loc7_ = param3.clone();
            if(param5 != null)
            {
               _loc7_.colorTransform(_loc7_.rect,new ColorTransform(param5.red / 255,param5.green / 255,param5.blue / 255));
            }
            _loc6_.bitmap = _loc7_;
            _loc6_.visible = param4;
         }
      }
      
      public function setSelectedColorIndex(param1:int, param2:Boolean = true) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(_SafeStr_5635 != param1 && param1 < _SafeStr_5334.numGridItems)
         {
            setSelectedItemVisibility(_SafeStr_5635,false);
            _SafeStr_5635 = param1;
            setSelectedItemVisibility(_SafeStr_5635,true);
         }
         if(param2 && _parentCallback != null)
         {
            _parentCallback(this);
         }
      }
      
      public function setSelectedColorById(param1:int) : void
      {
         var _loc2_:int = 0;
         if(!isInitialized)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_5941.length)
         {
            if(_SafeStr_5941[_loc2_].id == param1)
            {
               setSelectedColorIndex(_loc2_);
               return;
            }
            _loc2_++;
         }
         setSelectedColorIndex(0);
      }
      
      public function getSelectedColorId() : int
      {
         var _loc1_:_SafeCls_2699 = getSelectedColorData();
         if(_loc1_ != null)
         {
            return _loc1_.id;
         }
         return 0;
      }
      
      public function getSelectedColorData() : _SafeCls_2699
      {
         if(_SafeStr_5941 != null && _SafeStr_5635 >= 0 && _SafeStr_5635 < _SafeStr_5941.length)
         {
            return _SafeStr_5941[_SafeStr_5635];
         }
         return null;
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         var _loc3_:BitmapData = null;
         var _loc2_:BitmapDataAsset = _SafeStr_4571.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_)
         {
            _loc3_ = _loc2_.content as BitmapData;
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         throw new Exception("Failed to load bitmap asset " + param1 + " in ColorGridWidget");
      }
      
      private function setSelectedItemVisibility(param1:int, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         if(param1 < 0 || param1 >= _SafeStr_5334.numGridItems)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = _SafeStr_5334.getGridItemAt(param1) as _SafeCls_1828;
         if(_loc4_ != null)
         {
            _loc3_ = _loc4_.findChildByName("selected") as _SafeCls_1728;
            if(_loc3_ != null)
            {
               _loc3_.visible = param2;
            }
         }
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         setSelectedColorIndex(_SafeStr_5334.getGridItemIndex(param2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2699 = "_-Q2D"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_5237 = "_-Y1B"
 * @identifier _SafeStr_5334 = "_-Sl"
 * @identifier _SafeStr_5635 = "_-T1l"
 * @identifier _SafeStr_5941 = "_-Q2f"
 * @identifier _SafeStr_6619 = "_-01w"
 * @identifier _SafeStr_6799 = "_-82T"
 * @identifier _SafeStr_7580 = "_-cA"
 */
