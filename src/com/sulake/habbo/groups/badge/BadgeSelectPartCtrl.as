package com.sulake.habbo.groups.badge
{
   import _SafePkg_1731._SafeCls_3106;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.groups.HabboGroupsManager;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeSelectPartCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _SafeStr_4839:BadgeEditorCtrl;
      
      private var _SafeStr_5204:Vector.<BadgeEditorPartItem>;
      
      private var _SafeStr_5245:Vector.<BadgeEditorPartItem>;
      
      private var _SafeStr_4837:BadgeLayerOptions;
      
      private var _SafeStr_4690:_SafeCls_1828;
      
      private var _SafeStr_5545:_SafeCls_2133;
      
      private var _disposed:Boolean = false;
      
      public function BadgeSelectPartCtrl(param1:HabboGroupsManager, param2:BadgeEditorCtrl)
      {
         super();
         _SafeStr_4571 = param1;
         _SafeStr_4839 = param2;
      }
      
      public function get layerOptions() : BadgeLayerOptions
      {
         return _SafeStr_4837;
      }
      
      public function set layerOptions(param1:BadgeLayerOptions) : void
      {
         _SafeStr_4837 = param1;
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(!_disposed)
         {
            if(_SafeStr_4839.partSelectGrid != null && _SafeStr_4839.partSelectGrid.numGridItems > 0)
            {
               _SafeStr_4839.partSelectGrid.destroyGridItems();
            }
            if(_SafeStr_5245)
            {
               for each(_loc1_ in _SafeStr_5245)
               {
                  _loc1_.dispose();
               }
               _SafeStr_5245 = null;
            }
            if(_SafeStr_5204)
            {
               for each(_loc1_ in _SafeStr_5204)
               {
                  _loc1_.dispose();
               }
               _SafeStr_5204 = null;
            }
            _SafeStr_4837 = null;
            _SafeStr_5545 = null;
            _SafeStr_4690 = null;
            _SafeStr_4839 = null;
            _SafeStr_4571 = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function getSelectedPartIndex() : int
      {
         var _loc1_:int = -1;
         if(_SafeStr_4837 != null && _SafeStr_4839.partSelectGrid != null && _SafeStr_4690 != null)
         {
            _loc1_ = _SafeStr_4839.partSelectGrid.getGridItemIndex(_SafeStr_4690);
            if(_loc1_ != -1 && _SafeStr_4837.layerIndex != BadgeLayerCtrl.BASE_LAYER_INDEX)
            {
               _loc1_ -= 1;
            }
         }
         return _loc1_;
      }
      
      public function loadData() : void
      {
         var _loc1_:* = null;
         if(_SafeStr_5245 != null || _SafeStr_5204 != null)
         {
            return;
         }
         _SafeStr_5245 = new Vector.<BadgeEditorPartItem>();
         for each(_loc1_ in _SafeStr_4571.guildEditorData.baseParts)
         {
            _SafeStr_5245.push(new BadgeEditorPartItem(_SafeStr_4571,this,_SafeStr_5245.length,BadgeEditorPartItem.BASE_PART,_loc1_));
         }
         _SafeStr_5204 = new Vector.<BadgeEditorPartItem>();
         _SafeStr_5204.push(new BadgeEditorPartItem(_SafeStr_4571,this,-1,BadgeEditorPartItem.LAYER_PART));
         for each(_loc1_ in _SafeStr_4571.guildEditorData.layerParts)
         {
            _SafeStr_5204.push(new BadgeEditorPartItem(_SafeStr_4571,this,_SafeStr_5204.length - 1,BadgeEditorPartItem.LAYER_PART,_loc1_));
         }
      }
      
      public function updateGrid() : void
      {
         var _loc1_:* = null;
         _SafeStr_4690 = null;
         _SafeStr_5545 = null;
         _SafeStr_4837 = _SafeStr_4839.currentLayerOptions.clone();
         _SafeStr_4839.partSelectGrid.destroyGridItems();
         if(_SafeStr_4837.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            for each(_loc1_ in _SafeStr_5245)
            {
               _SafeStr_4839.partSelectGrid.addGridItem(createGridItem(_loc1_));
            }
         }
         else
         {
            for each(_loc1_ in _SafeStr_5204)
            {
               _SafeStr_4839.partSelectGrid.addGridItem(createGridItem(_loc1_));
            }
         }
      }
      
      private function createGridItem(param1:BadgeEditorPartItem) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1828 = _SafeStr_4571.getXmlWindow("badge_part_item") as _SafeCls_1828;
         _loc2_.procedure = onPartMouseEvent;
         setGridItemImage(_loc2_,param1);
         return _loc2_;
      }
      
      public function onBaseImageLoaded(param1:BadgeEditorPartItem) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         if(_SafeStr_4837 != null && _SafeStr_4837.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX && Boolean(_SafeStr_4839.partSelectContainer.visible))
         {
            _loc2_ = _SafeStr_4839.partSelectGrid.getGridItemAt(param1.partIndex) as _SafeCls_1828;
            setGridItemImage(_loc2_,param1);
         }
      }
      
      public function onLayerImageLoaded(param1:BadgeEditorPartItem) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         if(_SafeStr_4837 != null && _SafeStr_4837.layerIndex != BadgeLayerCtrl.BASE_LAYER_INDEX && Boolean(_SafeStr_4839.partSelectContainer.visible))
         {
            _loc2_ = _SafeStr_4839.partSelectGrid.getGridItemAt(param1.partIndex + 1) as _SafeCls_1828;
            setGridItemImage(_loc2_,param1);
         }
      }
      
      private function setGridItemImage(param1:_SafeCls_1828, param2:BadgeEditorPartItem) : void
      {
         var _loc5_:_SafeCls_2133 = null;
         var _loc4_:BitmapData = param2.getComposite(_SafeStr_4837);
         if(_loc4_ != null)
         {
            _loc5_ = param1.findChildByName("part") as _SafeCls_2133;
            _loc5_.bitmap = new BitmapData(_loc4_.width,_loc4_.height);
            _loc5_.bitmap.copyPixels(_loc4_,_loc4_.rect,new Point());
         }
         var _loc3_:_SafeCls_2133 = param1.findChildByName("selected") as _SafeCls_2133;
         _loc3_.bitmap = _SafeStr_4571.getButtonImage("badge_part_picker");
         if(param2.partIndex == _SafeStr_4837.partIndex)
         {
            _loc3_.visible = true;
            _SafeStr_5545 = _loc3_;
         }
         else
         {
            _loc3_.visible = false;
         }
      }
      
      private function onPartMouseEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_2254 = null;
         var _loc4_:_SafeCls_1828 = null;
         if(param1.type == "WME_OVER")
         {
            if(_SafeStr_4690 != param2)
            {
               if(_SafeStr_4690 != null)
               {
                  _loc3_ = _SafeStr_4690.findChildByName("background") as _SafeCls_2254;
                  if(_loc3_ != null)
                  {
                     _loc3_.color = 15329761;
                  }
               }
               _SafeStr_4690 = param2 as _SafeCls_1828;
               if(_SafeStr_4690 != null)
               {
                  _loc3_ = _SafeStr_4690.findChildByName("background") as _SafeCls_2254;
                  if(_loc3_ != null)
                  {
                     _loc3_.color = 14210761;
                  }
                  _SafeStr_4837.partIndex = getSelectedPartIndex();
                  _SafeStr_4839.onPartHover(this);
               }
            }
         }
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_5545 != null)
            {
               _SafeStr_5545.visible = false;
            }
            _loc4_ = param2 as _SafeCls_1828;
            if(_loc4_ != null)
            {
               _SafeStr_5545 = _loc4_.findChildByName("selected") as _SafeCls_2133;
               _SafeStr_5545.visible = true;
            }
            _SafeStr_4839.onPartSelected(this);
         }
      }
      
      public function getPartItemImage(param1:BadgeLayerOptions) : BitmapData
      {
         if(param1 == null || param1.partIndex < 0)
         {
            return null;
         }
         if(param1.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            if(_SafeStr_5245 != null && param1.partIndex < _SafeStr_5245.length)
            {
               return _SafeStr_5245[param1.partIndex].getComposite(param1);
            }
         }
         else if(_SafeStr_5204 != null && param1.partIndex + 1 < _SafeStr_5204.length)
         {
            return _SafeStr_5204[param1.partIndex + 1].getComposite(param1);
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_3106 = "_-t6"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_4837 = "_-O2y"
 * @identifier _SafeStr_4839 = "_-N5"
 * @identifier _SafeStr_5204 = "_-bB"
 * @identifier _SafeStr_5245 = "_-Q2u"
 * @identifier _SafeStr_5545 = "_-SX"
 */
