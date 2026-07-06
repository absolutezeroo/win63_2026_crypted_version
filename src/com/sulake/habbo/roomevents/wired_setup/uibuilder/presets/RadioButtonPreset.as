package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class RadioButtonPreset extends WiredUIPreset
   {
      
      public static var OPTION_PREFIX:String = "option_";
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_5570:IItemListWindow;
      
      private var _SafeStr_5392:IItemListWindow;
      
      private var _SafeStr_4714:TextPreset;
      
      private var _SafeStr_5077:StaticBitmapAssetWrapperPreset;
      
      private var _SafeStr_5121:IRadioButtonWindow;
      
      private var _SafeStr_10167:int = -1;
      
      private var _SafeStr_10064:int = -1;
      
      private var _spanRemainingWidth:Boolean = false;
      
      private var _extra1:WiredUIPreset;
      
      private var _extra2:WiredUIPreset;
      
      private var _last:Boolean;
      
      public function RadioButtonPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:RadioButtonParam, param5:Boolean = false)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("container_view") as _SafeCls_1828;
         _SafeStr_5570 = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_5392 = param2.createLayout("horizontal_list_view") as IItemListWindow;
         _last = param5;
         _SafeStr_5121 = param3.createRadioButtonView();
         if(param4.text != null && param4.text != "")
         {
            _SafeStr_4714 = param2.createText(param4.text,new TextParam(param4.extra1 != null ? 0 : 1));
         }
         if(param4.iconAssetName != null && param4.iconAssetName != "")
         {
            _SafeStr_5077 = param2.createBitmapWrapperPreset(resolveAssetFullName(param4.iconAssetName));
         }
         if(param3.radioButtonYOffset > 0)
         {
            if(_SafeStr_4714 != null)
            {
               _SafeStr_4714.window.y = param3.radioButtonYOffset;
            }
            if(_SafeStr_5077 != null)
            {
               _SafeStr_5077.window.y = param3.radioButtonYOffset;
            }
         }
         else if(param3.radioButtonYOffset < 0)
         {
            _SafeStr_5121.y = -param3.radioButtonYOffset;
         }
         _SafeStr_5121.name = OPTION_PREFIX + param4.id;
         _SafeStr_5121.id = param4.id;
         _SafeStr_5392.addListItem(_SafeStr_5121);
         if(_SafeStr_5077 != null)
         {
            _SafeStr_5392.addListItem(_SafeStr_5077.window);
         }
         if(_SafeStr_4714 != null)
         {
            _SafeStr_5392.addListItem(_SafeStr_4714.window);
         }
         _SafeStr_5392.spacing = param3.radioButtonSpacing;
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
            _SafeStr_5121.addEventListener("WE_SELECTED",onSelect);
            _SafeStr_5121.addEventListener("WE_UNSELECTED",onUnSelect);
            onUnSelect(null);
         }
         _container.addChild(_SafeStr_5570);
      }
      
      public function set text(param1:String) : void
      {
         if(_SafeStr_4714 != null)
         {
            _SafeStr_4714.text = param1;
         }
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
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc3_:int = 0;
         super.resizeToWidth(param1);
         _SafeStr_5392.width = param1;
         _container.width = param1;
         _SafeStr_5570.width = param1;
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
         var _loc2_:int = _SafeStr_5121.height + _SafeStr_5121.y;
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
            _SafeStr_5121.y = _loc3_;
            if(_SafeStr_4714 != null)
            {
               _SafeStr_4714.window.y = _loc3_ + _SafeStr_4572.radioButtonYOffset;
            }
            if(_SafeStr_5077 != null)
            {
               _SafeStr_5077.window.y = _loc3_ + _SafeStr_4572.radioButtonYOffset;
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
      
      public function get radioButton() : IRadioButtonWindow
      {
         return _SafeStr_5121;
      }
      
      public function set layoutRowIndex(param1:int) : void
      {
         _SafeStr_10167 = param1;
      }
      
      public function get layoutRowIndex() : int
      {
         return _SafeStr_10167;
      }
      
      public function set layoutColumnIndex(param1:int) : void
      {
         _SafeStr_10064 = param1;
      }
      
      public function get layoutColumnIndex() : int
      {
         return _SafeStr_10064;
      }
      
      public function set spanRemainingWidth(param1:Boolean) : void
      {
         _spanRemainingWidth = param1;
      }
      
      public function get spanRemainingWidth() : Boolean
      {
         return _spanRemainingWidth;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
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
         _SafeStr_5121 = null;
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
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4714 = "_-32F"
 * @identifier _SafeStr_5077 = "_-k1b"
 * @identifier _SafeStr_5121 = "_-qO"
 * @identifier _SafeStr_5392 = "_-42e"
 * @identifier _SafeStr_5570 = "_-u1s"
 * @identifier _SafeStr_10064 = "_-fU"
 * @identifier _SafeStr_10167 = "_-52j"
 */
