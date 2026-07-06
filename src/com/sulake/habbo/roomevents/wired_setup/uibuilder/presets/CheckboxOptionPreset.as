package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class CheckboxOptionPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_5570:IItemListWindow;
      
      private var _SafeStr_5392:IItemListWindow;
      
      private var _checkbox:_SafeCls_1857;
      
      private var _SafeStr_4714:TextPreset;
      
      private var _SafeStr_5077:StaticBitmapAssetWrapperPreset;
      
      private var _extra1:WiredUIPreset;
      
      private var _extra2:WiredUIPreset;
      
      private var _last:Boolean;
      
      public function CheckboxOptionPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:CheckboxOptionParam, param5:Boolean = false)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("growing_container_view") as _SafeCls_1828;
         _SafeStr_5570 = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_5392 = param2.createLayout("horizontal_list_view") as IItemListWindow;
         _last = param5;
         _checkbox = param3.createCheckboxView();
         _checkbox.id = param4.id;
         if(param4.text != null && param4.text != "")
         {
            _SafeStr_4714 = param2.createText(param4.text,new TextParam(param4.extra1 != null ? 0 : 1));
         }
         if(param4.iconAssetName != null && param4.iconAssetName != "")
         {
            _SafeStr_5077 = param2.createBitmapWrapperPreset(resolveAssetFullName(param4.iconAssetName));
         }
         if(param3.checkboxYOffset > 0)
         {
            if(_SafeStr_4714 != null)
            {
               _SafeStr_4714.window.y = param3.checkboxYOffset;
            }
            if(_SafeStr_5077 != null)
            {
               _SafeStr_5077.window.y = param3.checkboxYOffset;
            }
         }
         else if(param3.checkboxYOffset < 0)
         {
            _checkbox.y = -param3.checkboxYOffset;
         }
         _SafeStr_5392.addListItem(_checkbox);
         if(_SafeStr_5077 != null)
         {
            _SafeStr_5392.addListItem(_SafeStr_5077.window);
         }
         if(_SafeStr_4714 != null)
         {
            _SafeStr_5392.addListItem(_SafeStr_4714.window);
         }
         _SafeStr_5392.spacing = param3.checkboxSpacing;
         if(param4.extra1 != null)
         {
            _extra1 = param4.extra1;
            _SafeStr_5392.addListItem(_extra1.window);
         }
         _SafeStr_5570.addListItem(_SafeStr_5392);
         _SafeStr_5570.spacing = param3.optionExtraUnderSpacing;
         if(param4.extra2 != null)
         {
            _extra2 = param4.extra2;
            _SafeStr_5570.addListItem(_extra2.window);
            _extra2.window.x = param3.optionExtraUnderLeftMargin;
         }
         if(_extra1 != null || _extra2 != null)
         {
            _checkbox.addEventListener("WE_SELECTED",onSelect);
            _checkbox.addEventListener("WE_UNSELECTED",onUnSelect);
            onUnSelect(null);
         }
         _container.addChild(_SafeStr_5570);
      }
      
      private function onSelect(param1:_SafeCls_1884) : void
      {
         if(_extra1 != null)
         {
            _extra1.disabled = false;
         }
         if(_extra2 != null)
         {
            _extra2.disabled = false;
         }
      }
      
      private function onUnSelect(param1:_SafeCls_1884) : void
      {
         if(_extra1 != null)
         {
            _extra1.disabled = true;
         }
         if(_extra2 != null)
         {
            _extra2.disabled = true;
         }
      }
      
      override public function set disabled(param1:Boolean) : void
      {
         super.disabled = param1;
         if(!param1 && !selected)
         {
            onUnSelect(null);
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         Util.select(_checkbox,param1);
      }
      
      public function get selected() : Boolean
      {
         return _checkbox.isSelected;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc3_:int = 0;
         super.resizeToWidth(param1);
         _container.width = param1;
         _SafeStr_5570.width = param1;
         _SafeStr_5392.width = param1;
         if(_SafeStr_4714 != null && !_SafeStr_4714.canStretch && _extra1 != null)
         {
            throw new Error("Illegal UI combination: could not determine width of text");
         }
         if(_SafeStr_4714 != null && _extra1 == null)
         {
            _SafeStr_4714.resizeToWidth(param1 - _SafeStr_4714.window.x);
         }
         else if(_SafeStr_4714 != null)
         {
            _SafeStr_4714.resizeToWidth(_SafeStr_4714.width);
         }
         if(_extra1 != null)
         {
            _extra1.resizeToWidth(param1 - _extra1.window.x);
         }
         if(_extra2 != null)
         {
            _extra2.resizeToWidth(param1 - _extra2.window.x);
         }
         var _loc2_:int = _checkbox.height + _checkbox.y;
         if(_SafeStr_4714 != null)
         {
            _loc2_ = Math.max(_loc2_,_SafeStr_4714.window.height + _SafeStr_4714.window.y);
         }
         if(_SafeStr_5077 != null)
         {
            _loc2_ = Math.max(_loc2_,_SafeStr_5077.window.height + _SafeStr_5077.window.y);
         }
         if(_extra1 != null && _extra1.window.height > _loc2_)
         {
            _loc3_ = (_extra1.window.height - _loc2_) / 2;
            _checkbox.y = _loc3_;
            if(_SafeStr_4714 != null)
            {
               _SafeStr_4714.window.y = _loc3_ + _SafeStr_4572.checkboxYOffset;
            }
            if(_SafeStr_5077 != null)
            {
               _SafeStr_5077.window.y = _loc3_ + _SafeStr_4572.checkboxYOffset;
            }
            _loc2_ = _extra1.window.height;
         }
         _SafeStr_5392.height = _loc2_;
         if(!_last)
         {
            _container.height = Math.max(_SafeStr_5570.height + _SafeStr_4572.minimumOptionSpacing,_SafeStr_4572.minimumOptionHeight);
         }
         else
         {
            _container.height = _SafeStr_5570.height;
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      public function get checkbox() : _SafeCls_1857
      {
         return _checkbox;
      }
      
      override protected function get childPresets() : Array
      {
         var _loc1_:Array = [];
         if(_SafeStr_4714 != null)
         {
            _loc1_.push(_SafeStr_4714);
         }
         if(_SafeStr_5077 != null)
         {
            _loc1_.push(_SafeStr_5077);
         }
         if(_extra1 != null)
         {
            _loc1_.push(_extra1);
         }
         if(_extra2 != null)
         {
            _loc1_.push(_extra2);
         }
         return _loc1_;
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
         _SafeStr_5570 = null;
         _SafeStr_5392 = null;
         _SafeStr_4714 = null;
         _SafeStr_5077 = null;
         _checkbox = null;
         _extra1 = null;
         _extra2 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4714 = "_-32F"
 * @identifier _SafeStr_5077 = "_-k1b"
 * @identifier _SafeStr_5392 = "_-42e"
 * @identifier _SafeStr_5570 = "_-u1s"
 */
