package com.sulake.habbo.roomevents.wired_setup.inputsources.newpicker
{
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.InteractiveController;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   
   public class NewSourceTypeOption
   {
      
      private var _picker:NewSourceTypePicker;
      
      private var _container:_SafeCls_2168;
      
      private var _SafeStr_6249:int;
      
      private var _active:Boolean = false;
      
      private var _SafeStr_5943:Boolean = false;
      
      public function NewSourceTypeOption(param1:NewSourceTypePicker, param2:_SafeCls_2168, param3:int)
      {
         super();
         _picker = param1;
         _container = param2;
         _SafeStr_6249 = param3;
         _container.addEventListener("WME_CLICK",onClick);
         _container.addEventListener("WME_OVER",onOver);
         _container.addEventListener("WME_OUT",onOut);
         _container.addEventListener("WME_OUT",maybeCancelEvent);
         _container.addEventListener("WME_UP",maybeCancelEvent);
         var _loc4_:HabboUserDefinedRoomEvents = param1.roomEvents;
         var _loc5_:String = WiredInputSourcePicker.getTypeNameForSource(param3);
         _container.toolTipCaption = _loc4_.localization.getLocalization("wiredfurni.params.sourcetype." + _loc5_);
         typeImage.assetUri = "wired_styles_illumina_icon_source_" + _loc5_;
         typeImage.y = (_container.height + 1) / 2 - (typeImage.height + 1) / 2;
         updateVisuals();
      }
      
      public function activate() : void
      {
         _active = true;
         updateVisuals();
      }
      
      public function deactivate() : void
      {
         _active = false;
         updateVisuals();
      }
      
      private function updateVisuals() : void
      {
         var _loc2_:* = 0;
         var _loc1_:InteractiveController = InteractiveController(_container);
         _loc1_.setStateFlag(16,_active);
         _loc1_.setStateFlag(4,_SafeStr_5943);
         if(!_active && !_SafeStr_5943)
         {
            _container.color = 16777215;
            _picker.updateColorings();
            return;
         }
         if(_SafeStr_6249 == WiredInputSourcePicker.USER_SOURCE)
         {
            _loc2_ = 2526761;
         }
         else if(_SafeStr_6249 == WiredInputSourcePicker._SafeStr_4603)
         {
            _loc2_ = 12228630;
         }
         else if(_SafeStr_6249 == VariableExtraSourceTypes.CONTEXT_SOURCE)
         {
            _loc2_ = 11558430;
         }
         else
         {
            _loc2_ = 1934221;
         }
         var _loc3_:Number = 1.26;
         if(_SafeStr_5943 && !_active)
         {
            _loc3_ = 1.55;
         }
         _loc2_ = Util.lightenColor(_loc2_,_loc3_);
         _container.color = _loc2_;
         _picker.updateColorings();
      }
      
      public function get color() : uint
      {
         return _container.color;
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         if(!_container.isEnabled())
         {
            return;
         }
         _SafeStr_5943 = false;
         updateVisuals();
      }
      
      private function maybeCancelEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_OUT" && _active)
         {
            param1.preventWindowOperation();
         }
         if(param1.type == "WME_UP")
         {
            onClick(null);
            param1.preventWindowOperation();
         }
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         if(!_container.isEnabled())
         {
            return;
         }
         _SafeStr_5943 = true;
         updateVisuals();
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         _picker.onClick(this);
      }
      
      public function get option() : int
      {
         return _SafeStr_6249;
      }
      
      public function get container() : _SafeCls_2168
      {
         return _container;
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function get hovered() : Boolean
      {
         return _SafeStr_5943;
      }
      
      public function dispose() : void
      {
         if(_container != null)
         {
            _container.dispose();
            _container = null;
         }
      }
      
      private function get typeImage() : IStaticBitmapWrapperWindow
      {
         return IStaticBitmapWrapperWindow(_container.findChildByName("type_image"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6249 = "_-y14"
 */
