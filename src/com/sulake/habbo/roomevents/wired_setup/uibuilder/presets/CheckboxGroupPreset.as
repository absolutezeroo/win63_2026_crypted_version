package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class CheckboxGroupPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_5603:_SafeCls_481;
      
      private var _SafeStr_7295:Function;
      
      private var _SafeStr_6909:Vector.<IItemListWindow>;
      
      private var _SafeStr_5033:int;
      
      public function CheckboxGroupPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Function, param6:int = 1)
      {
         var _loc9_:Boolean = false;
         var _loc8_:CheckboxOptionPreset = null;
         super(param1,param2,param3);
         _container = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_5033 = param6;
         _SafeStr_7295 = param5;
         var _loc10_:int = 0;
         var _loc7_:IItemListWindow = null;
         if(_SafeStr_5033 > 0)
         {
            _SafeStr_6909 = new Vector.<IItemListWindow>();
         }
         _SafeStr_5603 = new _SafeCls_481();
         for each(var _loc11_ in param4)
         {
            if(_loc11_.id == -1)
            {
               _loc11_.id = _loc10_;
            }
            _loc9_ = param4[param4.length - 1] == _loc11_;
            _loc8_ = param2.createCheckboxOption(_loc11_,_loc9_);
            _SafeStr_5603.add(_loc11_.id,_loc8_);
            if(param6 > 1)
            {
               if(_loc10_ % param6 == 0)
               {
                  _loc7_ = param2.createLayout("horizontal_list_view") as IItemListWindow;
                  _loc7_.spacing = param3.genericHorizontalSpacing;
                  _SafeStr_6909.push(_loc7_);
                  _container.addListItem(_loc7_);
               }
               _loc7_.addListItem(_loc8_.window);
            }
            else
            {
               _container.addListItem(_loc8_.window);
            }
            if(param5 != null)
            {
               _loc8_.checkbox.addEventListener("WE_SELECTED",onSelectionChange);
               _loc8_.checkbox.addEventListener("WE_UNSELECTED",onSelectionChange);
            }
            _loc10_++;
         }
      }
      
      private function onSelectionChange(param1:_SafeCls_1884) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_7295 != null)
         {
            _loc2_ = param1.window.id;
            _SafeStr_7295(_loc2_,_SafeStr_4547(_loc2_).selected);
         }
      }
      
      public function _SafeStr_4547(param1:int) : CheckboxOptionPreset
      {
         return _SafeStr_5603.getValue(param1);
      }
      
      public function get numCheckboxes() : int
      {
         return _SafeStr_5603.length;
      }
      
      public function get mask() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_5603.getValues())
         {
            if(_loc2_.selected)
            {
               _loc1_ |= 1 << _loc2_.checkbox.id;
            }
         }
         return _loc1_;
      }
      
      public function set mask(param1:int) : void
      {
         var _loc2_:Boolean = false;
         for each(var _loc3_ in _SafeStr_5603.getValues())
         {
            _loc2_ = (param1 & 1 << _loc3_.checkbox.id) != 0;
            Util.select(_loc3_.checkbox,_loc2_);
         }
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc5_:IItemListWindow = null;
         super.resizeToWidth(param1);
         _container.width = param1;
         var _loc2_:int = (param1 - (_SafeStr_5033 - 1) * _SafeStr_4572.genericHorizontalSpacing) / _SafeStr_5033;
         var _loc3_:int = 0;
         for each(var _loc4_ in _SafeStr_5603.getValues())
         {
            _loc4_.resizeToWidth(_loc2_);
            if(_SafeStr_5033 > 1)
            {
               _loc5_ = _SafeStr_6909[int(_loc3_ / _SafeStr_5033)];
               if(_loc4_.window.height > _loc5_.height)
               {
                  _loc5_.height = _loc4_.window.height;
               }
            }
            _loc3_++;
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         return _SafeStr_5603.getValues();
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
         _SafeStr_5603 = null;
         _SafeStr_7295 = null;
         _SafeStr_6909 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_5033 = "_-xY"
 * @identifier _SafeStr_5603 = "_-nM"
 * @identifier _SafeStr_6909 = "_-11K"
 * @identifier _SafeStr_7295 = "_-D2G"
 */
