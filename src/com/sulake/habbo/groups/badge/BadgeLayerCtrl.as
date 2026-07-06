package com.sulake.habbo.groups.badge
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.groups.ColorGridCtrl;
   import com.sulake.habbo.groups.HabboGroupsManager;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeLayerCtrl
   {
      
      public static var BASE_LAYER_INDEX:int = 0;
      
      public static var PARENT_CONTAINER_NAME:String = "part_edit_list";
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _SafeStr_4839:BadgeEditorCtrl;
      
      private var _SafeStr_6721:int = 0;
      
      private var _SafeStr_4837:BadgeLayerOptions;
      
      private var _SafeStr_5424:_SafeCls_1828;
      
      private var _SafeStr_5945:ColorGridCtrl;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9900:BitmapData;
      
      private var _SafeStr_6334:_SafeCls_2133;
      
      private var _SafeStr_8343:_SafeCls_2013;
      
      private var _SafeStr_7001:_SafeCls_1828;
      
      private var _SafeStr_5976:_SafeCls_2133;
      
      private var _SafeStr_6910:_SafeCls_2133;
      
      public function BadgeLayerCtrl(param1:HabboGroupsManager, param2:BadgeEditorCtrl, param3:int)
      {
         super();
         _SafeStr_4571 = param1;
         _SafeStr_4839 = param2;
         _SafeStr_6721 = param3;
         _SafeStr_4837 = new BadgeLayerOptions();
         _SafeStr_4837.layerIndex = param3;
         _SafeStr_9900 = _SafeStr_4571.getButtonImage("badge_part_add");
      }
      
      public function createWindow() : void
      {
         if(_SafeStr_5424 != null)
         {
            return;
         }
         var _loc1_:IItemListWindow = _SafeStr_4839.partEditContainer.findChildByName(PARENT_CONTAINER_NAME) as IItemListWindow;
         _SafeStr_5424 = _SafeStr_4571.getXmlWindow("badge_layer") as _SafeCls_1828;
         var _loc2_:_SafeCls_1828 = _SafeStr_5424.findChildByName("preview_container") as _SafeCls_1828;
         _SafeStr_6334 = _loc2_.findChildByName("part_preview") as _SafeCls_2133;
         _SafeStr_6334.bitmap = _SafeStr_4571.getButtonImage("badge_part_add");
         _SafeStr_8343 = _loc2_.findChildByName("part_button") as _SafeCls_2013;
         _SafeStr_8343.procedure = onPartPreviewButtonClick;
         _SafeStr_7001 = _SafeStr_5424.findChildByName("position_container") as _SafeCls_1828;
         _SafeStr_5976 = _SafeStr_7001.findChildByName("position_picker") as _SafeCls_2133;
         _SafeStr_5976.bitmap = _SafeStr_4571.getButtonImage("position_picker");
         _SafeStr_6910 = _SafeStr_7001.findChildByName("position_grid") as _SafeCls_2133;
         _SafeStr_6910.bitmap = _SafeStr_4571.getButtonImage("position_grid");
         if(_SafeStr_6721 == 0)
         {
            _SafeStr_6910.visible = false;
            _SafeStr_5976.visible = false;
         }
         else
         {
            _SafeStr_6910.procedure = onPositionGridClick;
         }
         _SafeStr_5945 = new ColorGridCtrl(_SafeStr_4571,onColorSelected);
         _SafeStr_5945.createAndAttach(_SafeStr_5424,"color_selector",_SafeStr_4571.guildEditorData.badgeColors);
         if(_SafeStr_4837.layerIndex == BASE_LAYER_INDEX)
         {
            _loc1_.addListItem(_SafeStr_5424);
         }
         else
         {
            _loc1_.addListItemAt(_SafeStr_5424,0);
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_5945)
            {
               _SafeStr_5945.dispose();
               _SafeStr_5945 = null;
            }
            if(_SafeStr_5424)
            {
               _SafeStr_5424.dispose();
               _SafeStr_5424 = null;
            }
            _SafeStr_6334 = null;
            _SafeStr_8343 = null;
            _SafeStr_7001 = null;
            _SafeStr_5976 = null;
            _SafeStr_6910 = null;
            _SafeStr_4571 = null;
            _disposed = true;
         }
      }
      
      public function setLayerOptions(param1:BadgeLayerOptions) : void
      {
         if(param1.layerIndex != _SafeStr_4837.layerIndex)
         {
            throw new Error("Tried to set layer option with invalid layerIndex value");
         }
         var _loc2_:Boolean = false;
         var _loc3_:BadgeLayerOptions = _SafeStr_4837;
         _SafeStr_4837 = param1.clone();
         if(!_SafeStr_4837.isGridEqual(_loc3_))
         {
            updatePositionPicker(false);
            _loc2_ = true;
         }
         if(_loc3_.colorIndex != _SafeStr_4837.colorIndex)
         {
            _SafeStr_5945.setSelectedColorIndex(_SafeStr_4837.colorIndex,false);
            _SafeStr_4837.colorIndex = _SafeStr_5945.selectedColorIndex;
            _loc2_ = true;
         }
         if(_loc2_ || _loc3_.partIndex != _SafeStr_4837.partIndex)
         {
            updateSelectedPart();
         }
      }
      
      public function get layerOptions() : BadgeLayerOptions
      {
         return _SafeStr_4837;
      }
      
      public function updateSelectedPart() : void
      {
         var _loc1_:BitmapData = null;
         if(_SafeStr_4839.badgeSelectPartCtrl)
         {
            _loc1_ = _SafeStr_4839.badgeSelectPartCtrl.getPartItemImage(layerOptions);
         }
         if(_loc1_ == null)
         {
            _loc1_ = _SafeStr_9900;
         }
         _SafeStr_6334.bitmap.dispose();
         _SafeStr_6334.bitmap = new BitmapData(_loc1_.width,_loc1_.height);
         _SafeStr_6334.bitmap.copyPixels(_loc1_,_loc1_.rect,new Point());
         _SafeStr_4839.onPartChanged(this);
      }
      
      private function updatePositionPicker(param1:Boolean = true) : void
      {
         _SafeStr_5976.x = _SafeStr_4837.gridX * 14 + 1;
         _SafeStr_5976.y = _SafeStr_4837.gridY * 14 + 1;
         if(param1)
         {
            updateSelectedPart();
         }
      }
      
      private function onPositionGridClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK" || !_SafeStr_5976)
         {
            return;
         }
         var _loc3_:WindowMouseEvent = param1 as WindowMouseEvent;
         _SafeStr_4837.gridX = Math.min(2,Math.max(0,Math.floor(_loc3_.localX / 14)));
         _SafeStr_4837.gridY = Math.min(2,Math.max(0,Math.floor(_loc3_.localY / 14)));
         updatePositionPicker();
      }
      
      private function onPartPreviewButtonClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4839.onShowSelectPart(this);
      }
      
      public function onColorSelected(param1:ColorGridCtrl) : void
      {
         if(_SafeStr_4837.colorIndex != param1.selectedColorIndex)
         {
            _SafeStr_4837.colorIndex = param1.selectedColorIndex;
            updateSelectedPart();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4837 = "_-O2y"
 * @identifier _SafeStr_4839 = "_-N5"
 * @identifier _SafeStr_5424 = "_-Ng"
 * @identifier _SafeStr_5945 = "_-f1T"
 * @identifier _SafeStr_5976 = "_-Bo"
 * @identifier _SafeStr_6334 = "_-G1O"
 * @identifier _SafeStr_6721 = "_-JQ"
 * @identifier _SafeStr_6910 = "_-K2S"
 * @identifier _SafeStr_7001 = "_-M9"
 * @identifier _SafeStr_8343 = "_-p11"
 * @identifier _SafeStr_9900 = "_-cZ"
 */
