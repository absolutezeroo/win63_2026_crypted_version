package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDimmerStateUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDimmerUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDimmerUpdateEventPresetItem;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDimmerChangeStateMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDimmerPreviewMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDimmerSavePresetMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class DimmerFurniWidget extends RoomWidgetBase
   {
      
      private static const AVAILABLE_COLORS:Array = new Array(7665141,21495,15161822,15353138,15923281,8581961,0);
      
      private static const _SafeStr_7879:Array = new Array(76,76);
      
      private var _SafeStr_4550:DimmerView;
      
      private var _SafeStr_5957:Array;
      
      private var _SafeStr_6488:int;
      
      private var _SafeStr_10099:int;
      
      private var _SafeStr_7207:int;
      
      private var _color:uint = 16777215;
      
      private var _SafeStr_7330:uint = 255;
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_6008:Boolean;
      
      public function DimmerFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null, param4:_SafeCls_85 = null)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get isOn() : Boolean
      {
         return _SafeStr_6008;
      }
      
      public function get presets() : Array
      {
         return _SafeStr_5957;
      }
      
      public function get colors() : Array
      {
         return AVAILABLE_COLORS;
      }
      
      public function get minLights() : Array
      {
         return _SafeStr_7879;
      }
      
      public function get selectedPresetIndex() : int
      {
         return _SafeStr_6488;
      }
      
      public function set selectedPresetIndex(param1:int) : void
      {
         _SafeStr_6488 = param1;
      }
      
      override public function dispose() : void
      {
         disposeInterface();
         _SafeStr_5957 = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWDUE_PRESETS",onPresets);
         param1.addEventListener("RWDUE_HIDE",onHide);
         param1.addEventListener("RWDSUE_DIMMER_STATE",onDimmerState);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWDUE_PRESETS",onPresets);
         param1.removeEventListener("RWDUE_HIDE",onHide);
         param1.removeEventListener("RWDSUE_DIMMER_STATE",onDimmerState);
      }
      
      private function onPresets(param1:RoomWidgetDimmerUpdateEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:RoomWidgetDimmerUpdateEventPresetItem = null;
         var _loc2_:DimmerFurniWidgetPresetItem = null;
         _SafeStr_7108 = param1.itemId;
         _SafeStr_6008 = param1.isOn;
         _SafeStr_6488 = param1.selectedPresetId - 1;
         _SafeStr_5957 = [];
         _loc3_ = 0;
         while(_loc3_ < param1.presets.length)
         {
            _loc4_ = param1.presets[_loc3_];
            _loc2_ = new DimmerFurniWidgetPresetItem(_loc4_.id,_loc4_.type,_loc4_.color,_loc4_.light);
            _SafeStr_5957.push(_loc2_);
            _loc3_++;
         }
         showInterface();
      }
      
      private function onHide(param1:RoomWidgetDimmerUpdateEvent) : void
      {
         if(_SafeStr_7108 == param1.itemId)
         {
            disposeInterface();
         }
      }
      
      private function disposeInterface() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      private function onDimmerState(param1:RoomWidgetDimmerStateUpdateEvent) : void
      {
         var _loc2_:RoomWidgetDimmerPreviewMessage = null;
         if(param1 == null)
         {
            return;
         }
         if(param1.state > 0)
         {
            _SafeStr_10099 = param1.objectId;
         }
         if(_SafeStr_10099 == param1.objectId)
         {
            _SafeStr_7207 = param1.effectId;
            _color = param1.color;
            _SafeStr_7330 = param1.brightness;
         }
         if(_SafeStr_7108 == param1.objectId)
         {
            _SafeStr_6008 = param1.state > 0;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.update();
         }
         if(!validateBrightness(_SafeStr_7330,_SafeStr_7207))
         {
            return;
         }
         _loc2_ = new RoomWidgetDimmerPreviewMessage(_color,_SafeStr_7330,_SafeStr_7207 == 2);
         messageListener.processWidgetMessage(_loc2_);
      }
      
      private function showInterface() : void
      {
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = new DimmerView(this);
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.showInterface();
         }
      }
      
      public function storeCurrentSetting(param1:Boolean) : void
      {
         var _loc6_:RoomWidgetDimmerSavePresetMessage = null;
         if(!_SafeStr_6008)
         {
            return;
         }
         if(messageListener == null)
         {
            return;
         }
         var _loc7_:int = _SafeStr_6488 + 1;
         if(_SafeStr_5957 == null || _loc7_ < 0 || _loc7_ > _SafeStr_5957.length)
         {
            return;
         }
         var _loc5_:int = _SafeStr_4550.selectedType;
         var _loc4_:uint = uint(colors[_SafeStr_4550.selectedColorIndex]);
         var _loc3_:int = _SafeStr_4550.selectedBrightness;
         var _loc2_:DimmerFurniWidgetPresetItem = _SafeStr_5957[_SafeStr_6488] as DimmerFurniWidgetPresetItem;
         if(_loc2_ != null && _loc2_.type == _loc5_ && _loc2_.color == _loc4_ && _loc2_.light == _loc3_ && !param1)
         {
            return;
         }
         _loc2_.type = _loc5_;
         _loc2_.color = _loc4_;
         _loc2_.light = _loc3_;
         if(!validateBrightness(_loc3_,_loc5_))
         {
            return;
         }
         _loc6_ = new RoomWidgetDimmerSavePresetMessage(_loc7_,_loc5_,_loc4_,_loc3_,param1,_SafeStr_7108);
         messageListener.processWidgetMessage(_loc6_);
      }
      
      public function previewCurrentSetting() : void
      {
         var _loc1_:RoomWidgetDimmerPreviewMessage = null;
         if(!_SafeStr_6008)
         {
            return;
         }
         if(messageListener == null)
         {
            return;
         }
         if(!validateBrightness(_SafeStr_4550.selectedBrightness,_SafeStr_4550.selectedType))
         {
            return;
         }
         _loc1_ = new RoomWidgetDimmerPreviewMessage(colors[_SafeStr_4550.selectedColorIndex],_SafeStr_4550.selectedBrightness,_SafeStr_4550.selectedType == 2);
         messageListener.processWidgetMessage(_loc1_);
      }
      
      public function changeRoomDimmerState() : void
      {
         var _loc1_:RoomWidgetDimmerChangeStateMessage = null;
         if(messageListener != null)
         {
            _loc1_ = new RoomWidgetDimmerChangeStateMessage(_SafeStr_7108);
            messageListener.processWidgetMessage(_loc1_);
         }
      }
      
      public function removePreview() : void
      {
         var _loc1_:RoomWidgetDimmerPreviewMessage = null;
         if(messageListener == null)
         {
            return;
         }
         if(!validateBrightness(_SafeStr_7330,_SafeStr_7207))
         {
            return;
         }
         _loc1_ = new RoomWidgetDimmerPreviewMessage(_color,_SafeStr_7330,_SafeStr_7207 == 2);
         messageListener.processWidgetMessage(_loc1_);
      }
      
      private function validateBrightness(param1:uint, param2:int) : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5957 = "_-C2R"
 * @identifier _SafeStr_6008 = "_-D1n"
 * @identifier _SafeStr_6488 = "_-21V"
 * @identifier _SafeStr_7108 = "_-Q9"
 * @identifier _SafeStr_7207 = "_-S1O"
 * @identifier _SafeStr_7330 = "_-S19"
 * @identifier _SafeStr_7879 = "_-N8"
 * @identifier _SafeStr_10099 = "_-B16"
 */
