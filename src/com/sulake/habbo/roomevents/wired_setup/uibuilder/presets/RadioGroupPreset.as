package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ItemListController;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class RadioGroupPreset extends WiredUIPreset
   {
      
      private var _container:ISelectorWindow;
      
      private var _SafeStr_6066:Vector.<RadioButtonPreset>;
      
      private var _SafeStr_7295:Function;
      
      private var _SafeStr_6909:Vector.<IItemListWindow>;
      
      private var _SafeStr_5033:int;
      
      public function RadioGroupPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Function, param6:int = 1)
      {
         var _loc7_:Boolean = false;
         var _loc9_:RadioButtonPreset = null;
         super(param1,param2,param3);
         _container = param2.createLayout("radio_group_view") as ISelectorWindow;
         _SafeStr_5033 = param6;
         var _loc10_:IItemListWindow = null;
         if(_SafeStr_5033 > 0)
         {
            _SafeStr_6909 = new Vector.<IItemListWindow>();
         }
         _SafeStr_6066 = new Vector.<RadioButtonPreset>();
         var _loc11_:int = -1;
         var _loc12_:int = 0;
         for each(var _loc13_ in param4)
         {
            _loc7_ = param4[param4.length - 1] == _loc13_;
            _loc9_ = param2.createRadioButton(_loc13_,_loc7_);
            _SafeStr_6066.push(_loc9_);
            if(param6 > 1)
            {
               if(_loc12_ == 0)
               {
                  _loc10_ = param2.createLayout("horizontal_list_view") as IItemListWindow;
                  _loc10_.spacing = param3.genericHorizontalSpacing;
                  _SafeStr_6909.push(_loc10_);
                  itemList.addListItem(_loc10_);
                  _loc11_++;
               }
               _loc10_.addListItem(_loc9_.window);
               _loc9_.layoutRowIndex = _loc11_;
               _loc9_.layoutColumnIndex = _loc12_;
               _loc9_.spanRemainingWidth = _loc13_.newLine;
               if(_loc13_.newLine || _loc12_ == param6 - 1)
               {
                  _loc12_ = 0;
               }
               else
               {
                  _loc12_++;
               }
            }
            else
            {
               itemList.addListItem(_loc9_.window);
            }
            if(param5 != null)
            {
               _loc9_.radioButton.addEventListener("WE_SELECTED",onSelectionChange);
            }
         }
         selected = 0;
         _SafeStr_7295 = param5;
      }
      
      private function onSelectionChange(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_7295 != null)
         {
            _SafeStr_7295(selected);
         }
      }
      
      public function get selected() : int
      {
         return _container.getSelected().id;
      }
      
      public function set selected(param1:int) : void
      {
         var _loc2_:IRadioButtonWindow = _container.findChildByName(RadioButtonPreset.OPTION_PREFIX + param1) as IRadioButtonWindow;
         _container.setSelected(_loc2_);
      }
      
      public function setOptionDisabled(param1:int, param2:Boolean) : void
      {
         _SafeStr_6066[param1].disabled = param2;
      }
      
      public function _SafeStr_4547(param1:int) : RadioButtonPreset
      {
         return _SafeStr_6066[param1];
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:IItemListWindow = null;
         super.resizeToWidth(param1);
         _container.width = param1;
         itemList.width = param1;
         var _loc3_:int = (param1 - (_SafeStr_5033 - 1) * _SafeStr_4572.genericHorizontalSpacing) / _SafeStr_5033;
         if(_SafeStr_5033 > 1)
         {
            for each(var _loc7_ in _SafeStr_6909)
            {
               _loc7_.height = 0;
               _loc7_.width = param1;
            }
         }
         var _loc4_:int = 0;
         for each(var _loc6_ in _SafeStr_6066)
         {
            _loc2_ = _loc3_;
            if(_SafeStr_5033 > 1 && _loc6_.spanRemainingWidth)
            {
               _loc5_ = _loc6_.layoutColumnIndex * _loc3_ + _loc6_.layoutColumnIndex * _SafeStr_4572.genericHorizontalSpacing;
               _loc2_ = Math.max(_loc3_,param1 - _loc5_);
            }
            _loc6_.resizeToWidth(_loc2_);
            if(_SafeStr_5033 > 1)
            {
               _loc8_ = _SafeStr_6909[_loc6_.layoutRowIndex];
               if(_loc6_.window.height > _loc8_.height)
               {
                  _loc8_.height = _loc6_.window.height;
               }
            }
            _loc4_++;
         }
      }
      
      private function get itemList() : ItemListController
      {
         return _container.findChildByName("radio_button_list") as ItemListController;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         return toArray(_SafeStr_6066);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _SafeStr_6066 = null;
         _SafeStr_7295 = null;
         _SafeStr_6909 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_5033 = "_-xY"
 * @identifier _SafeStr_6066 = "_-92g"
 * @identifier _SafeStr_6909 = "_-11K"
 * @identifier _SafeStr_7295 = "_-D2G"
 */
