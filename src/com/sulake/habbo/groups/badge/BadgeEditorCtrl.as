package com.sulake.habbo.groups.badge
{
   import _SafePkg_1731._SafeCls_2551;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.groups.*;
   import com.sulake.habbo.groups.events.HabboGroupsEditorData;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeEditorCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_7580:_SafeCls_1828;
      
      private var _SafeStr_5846:Array;
      
      private var _SafeStr_5356:BadgeSelectPartCtrl;
      
      private var _disposed:Boolean = false;
      
      private var _layers:Vector.<BadgeLayerCtrl>;
      
      private var _SafeStr_5428:BadgeLayerOptions;
      
      private var _SafeStr_5004:_SafeCls_1828;
      
      private var _SafeStr_6608:IItemGridWindow;
      
      private var _SafeStr_5416:_SafeCls_1828;
      
      private var _badgePreviewImages:Vector.<_SafeCls_2133>;
      
      public function BadgeEditorCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_4571 = param1;
         _SafeStr_4571.events.addEventListener("HGE_EDIT_INFO",onHabboGroupsEditorData);
         _SafeStr_5356 = new BadgeSelectPartCtrl(_SafeStr_4571,this);
         _layers = new Vector.<BadgeLayerCtrl>();
         _layers.push(new BadgeLayerCtrl(_SafeStr_4571,this,0));
         _layers.push(new BadgeLayerCtrl(_SafeStr_4571,this,1));
         _layers.push(new BadgeLayerCtrl(_SafeStr_4571,this,2));
         _layers.push(new BadgeLayerCtrl(_SafeStr_4571,this,3));
         _layers.push(new BadgeLayerCtrl(_SafeStr_4571,this,4));
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get partEditContainer() : _SafeCls_1828
      {
         return _SafeStr_5416;
      }
      
      public function get partSelectContainer() : _SafeCls_1828
      {
         return _SafeStr_5004;
      }
      
      public function get partSelectGrid() : IItemGridWindow
      {
         return _SafeStr_6608;
      }
      
      public function get currentLayerOptions() : BadgeLayerOptions
      {
         return _SafeStr_5428;
      }
      
      public function get badgeSelectPartCtrl() : BadgeSelectPartCtrl
      {
         return _SafeStr_5356;
      }
      
      public function get isIntialized() : Boolean
      {
         return _window != null && _SafeStr_5846 != null;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_layers)
            {
               for each(var _loc1_ in _layers)
               {
                  _loc1_.dispose();
               }
               _layers = null;
            }
            if(_SafeStr_5356)
            {
               _SafeStr_5356.dispose();
               _SafeStr_5356 = null;
            }
            if(_SafeStr_5004)
            {
               _SafeStr_5004.dispose();
               _SafeStr_5004 = null;
            }
            if(_SafeStr_6608)
            {
               _SafeStr_6608.dispose();
               _SafeStr_6608 = null;
            }
            if(_SafeStr_5416)
            {
               _SafeStr_5416.dispose();
               _SafeStr_5416 = null;
            }
            if(_badgePreviewImages)
            {
               for each(var _loc2_ in _badgePreviewImages)
               {
                  _loc2_.dispose();
               }
               _badgePreviewImages = null;
            }
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _SafeStr_5846 = null;
            _SafeStr_5428 = null;
            _window = null;
            _SafeStr_4571 = null;
            _disposed = true;
         }
      }
      
      public function onHabboGroupsEditorData(param1:HabboGroupsEditorData) : void
      {
         _SafeStr_5356.loadData();
         createWindow(null,null);
      }
      
      public function createWindow(param1:_SafeCls_1828, param2:Array) : void
      {
         var _loc3_:int = 0;
         if(_window != null || _disposed)
         {
            return;
         }
         if(param1 != null)
         {
            _SafeStr_7580 = param1;
         }
         if(param2 != null)
         {
            _SafeStr_5846 = param2;
         }
         if(_SafeStr_7580 == null || _SafeStr_5846 == null || _SafeStr_4571 == null || _SafeStr_4571.guildEditorData == null)
         {
            return;
         }
         _window = _SafeStr_4571.getXmlWindow("badge_editor") as _SafeCls_1828;
         var _loc4_:_SafeCls_1828 = _window.findChildByName("guild_badge") as _SafeCls_1828;
         _badgePreviewImages = new Vector.<_SafeCls_2133>();
         _badgePreviewImages.push(_loc4_.findChildByName("layer_0") as _SafeCls_2133);
         _badgePreviewImages.push(_loc4_.findChildByName("layer_1") as _SafeCls_2133);
         _badgePreviewImages.push(_loc4_.findChildByName("layer_2") as _SafeCls_2133);
         _badgePreviewImages.push(_loc4_.findChildByName("layer_3") as _SafeCls_2133);
         _badgePreviewImages.push(_loc4_.findChildByName("layer_4") as _SafeCls_2133);
         _SafeStr_5416 = _window.findChildByName("part_edit") as _SafeCls_1828;
         _SafeStr_5004 = _window.findChildByName("part_select") as _SafeCls_1828;
         _SafeStr_5004.visible = false;
         _SafeStr_6608 = _SafeStr_5004.findChildByName("part_select_grid") as IItemGridWindow;
         _loc3_ = 0;
         while(_loc3_ < _layers.length)
         {
            _layers[_loc3_].createWindow();
            _loc3_++;
         }
         resetLayerOptions(_SafeStr_5846);
         _SafeStr_7580.addChild(_window);
      }
      
      public function resetLayerOptions(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(!this.isIntialized)
         {
            return;
         }
         if(_SafeStr_5004.visible)
         {
            _SafeStr_5004.visible = false;
            _SafeStr_5416.visible = true;
         }
         _SafeStr_5846 = param1;
         _SafeStr_5428 = null;
         _SafeStr_5416.visible = true;
         _SafeStr_5004.visible = false;
         _SafeStr_5356.loadData();
         _loc2_ = 0;
         while(_loc2_ < _layers.length)
         {
            _layers[_loc2_].setLayerOptions(createLayerOption(_loc2_));
            _layers[_loc2_].updateSelectedPart();
            _loc2_++;
         }
      }
      
      private function createLayerOption(param1:int) : BadgeLayerOptions
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_2551 = _SafeStr_5846[param1] as _SafeCls_2551;
         var _loc4_:BadgeLayerOptions = new BadgeLayerOptions();
         _loc4_.layerIndex = param1;
         _loc4_.colorIndex = 0;
         _loc4_.setGrid(_loc2_.position);
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_4571.guildEditorData.badgeColors.length)
         {
            if(_SafeStr_4571.guildEditorData.badgeColors[_loc3_].id == _loc2_.colorId)
            {
               _loc4_.colorIndex = _loc3_;
               break;
            }
            _loc3_++;
         }
         if(param1 == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_4571.guildEditorData.baseParts.length)
            {
               if(_SafeStr_4571.guildEditorData.baseParts[_loc3_].id == _loc2_.partId)
               {
                  _loc4_.partIndex = _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_4571.guildEditorData.layerParts.length)
            {
               if(_SafeStr_4571.guildEditorData.layerParts[_loc3_].id == _loc2_.partId)
               {
                  _loc4_.partIndex = _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         return _loc4_;
      }
      
      public function onPartSelected(param1:BadgeSelectPartCtrl) : void
      {
         _SafeStr_5428.partIndex = param1.getSelectedPartIndex();
         _layers[_SafeStr_5428.layerIndex].setLayerOptions(currentLayerOptions);
         _SafeStr_5416.visible = true;
         _SafeStr_5004.visible = false;
      }
      
      public function onPartHover(param1:BadgeSelectPartCtrl) : void
      {
         updatePreviewImage(param1.layerOptions);
      }
      
      public function onPartChanged(param1:BadgeLayerCtrl) : void
      {
         updatePreviewImage(param1.layerOptions);
      }
      
      public function updatePreviewImage(param1:BadgeLayerOptions) : void
      {
         var _loc2_:BitmapData = _SafeStr_5356.getPartItemImage(param1);
         if(_loc2_ != null)
         {
            _badgePreviewImages[param1.layerIndex].bitmap = _loc2_.clone();
            _badgePreviewImages[param1.layerIndex].visible = true;
         }
         else
         {
            _badgePreviewImages[param1.layerIndex].visible = false;
         }
      }
      
      public function onShowSelectPart(param1:BadgeLayerCtrl) : void
      {
         var _loc2_:BadgeLayerOptions = _SafeStr_5428;
         _SafeStr_5428 = param1.layerOptions.clone();
         if(!param1.layerOptions.equalVisuals(_loc2_))
         {
            _SafeStr_5356.updateGrid();
         }
         else
         {
            _SafeStr_5356.layerOptions = _SafeStr_5428.clone();
         }
         _SafeStr_5416.visible = false;
         _SafeStr_5004.visible = true;
      }
      
      public function onViewChange() : void
      {
         if(isIntialized && Boolean(_SafeStr_5004.visible))
         {
            updatePreviewImage(_SafeStr_5428);
            _SafeStr_5416.visible = true;
            _SafeStr_5004.visible = false;
         }
      }
      
      public function getBadgeSettings() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         for each(var _loc4_ in _layers)
         {
            _loc2_ = getLayerPartId(_loc4_.layerOptions);
            if(_loc2_ >= 0)
            {
               _loc3_ = getLayerColorId(_loc4_.layerOptions);
               if(_loc3_ >= 0)
               {
                  _loc1_.push(_loc2_);
                  _loc1_.push(_loc3_);
                  _loc1_.push(_loc4_.layerOptions.position);
               }
            }
         }
         return _loc1_;
      }
      
      public function get primaryColorIndex() : int
      {
         if(_layers == null)
         {
            return 0;
         }
         var _loc1_:int = 0;
         for each(var _loc2_ in _layers)
         {
            if(!(getLayerPartId(_loc2_.layerOptions) < 0 || getLayerColorId(_loc2_.layerOptions) < 0))
            {
               _loc1_ = _loc2_.layerOptions.colorIndex;
            }
         }
         return _loc1_;
      }
      
      public function get secondaryColorIndex() : int
      {
         if(_layers != null)
         {
            return _layers[0].layerOptions.colorIndex;
         }
         return 0;
      }
      
      public function getBadgeBitmap() : BitmapData
      {
         var _loc1_:BitmapData = new BitmapData(BadgeEditorPartItem.IMAGE_WIDTH,BadgeEditorPartItem.IMAGE_HEIGHT,true,15329761);
         for each(var _loc2_ in _badgePreviewImages)
         {
            if(_loc2_.visible)
            {
               _loc1_.copyPixels(_loc2_.bitmap,_loc1_.rect,new Point(),null,null,true);
            }
         }
         return _loc1_;
      }
      
      private function getLayerPartId(param1:BadgeLayerOptions) : int
      {
         if(param1.partIndex < 0)
         {
            return -1;
         }
         if(param1.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            if(param1.partIndex >= _SafeStr_4571.guildEditorData.baseParts.length)
            {
               return -1;
            }
            return _SafeStr_4571.guildEditorData.baseParts[param1.partIndex].id;
         }
         if(param1.partIndex >= _SafeStr_4571.guildEditorData.layerParts.length)
         {
            return -1;
         }
         return _SafeStr_4571.guildEditorData.layerParts[param1.partIndex].id;
      }
      
      private function getLayerColorId(param1:BadgeLayerOptions) : int
      {
         if(param1.colorIndex < 0 || param1.colorIndex >= _SafeStr_4571.guildEditorData.badgeColors.length)
         {
            return -1;
         }
         return _SafeStr_4571.guildEditorData.badgeColors[param1.colorIndex].id;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2551 = "_-s1m"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_5004 = "_-5F"
 * @identifier _SafeStr_5356 = "_-e1k"
 * @identifier _SafeStr_5416 = "_-Cf"
 * @identifier _SafeStr_5428 = "_-Qt"
 * @identifier _SafeStr_5846 = "_-73"
 * @identifier _SafeStr_6608 = "_-m7"
 * @identifier _SafeStr_7580 = "_-cA"
 */
