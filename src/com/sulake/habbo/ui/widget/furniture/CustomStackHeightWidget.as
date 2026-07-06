package com.sulake.habbo.ui.widget.furniture
{
   import _SafePkg_2609._SafeCls_2880;
   import _SafePkg_2609._SafeCls_3040;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_3852;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class CustomStackHeightWidget extends RoomWidgetBase
   {
      
      private static const SLIDER_RANGE:int = 10;
      
      private static const MAX_HEIGHT:int = 80;
      
      private static const SLIDER_BUTTON_WIDTH:int = 20;
      
      private static const SLIDER_LIVE_UPDATE_INTERVAL_MS:int = 30;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6628:int;
      
      private var _ignoreCheckboxEvents:Boolean;
      
      private var _ignoreInputChangeEvents:Boolean;
      
      private var _SafeStr_5931:Boolean;
      
      private var _hasUnsavedInputChanges:Boolean;
      
      private var _SafeStr_6533:Boolean;
      
      private var _SafeStr_6414:Boolean;
      
      private var _SafeStr_6386:Boolean;
      
      private var _lastSliderSendTime:int = -30;
      
      private var _SafeStr_7307:Number = NaN;
      
      private var _SafeStr_5129:Timer;
      
      public function CustomStackHeightWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null, param4:_SafeCls_85 = null)
      {
         super(param1,param2,param3,param4);
         _SafeCls_3852(param1).widget = this;
         _SafeStr_5129 = new Timer(30,1);
         _SafeStr_5129.addEventListener("timerComplete",onSliderSendTimer);
      }
      
      override public function dispose() : void
      {
         destroyWindow();
         if(_SafeStr_5129)
         {
            _SafeStr_5129.stop();
            _SafeStr_5129.removeEventListener("timerComplete",onSliderSendTimer);
            _SafeStr_5129 = null;
         }
         super.dispose();
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _window;
      }
      
      private function createWindow() : void
      {
         if(!_window)
         {
            _window = _SafeCls_1828(windowManager.buildFromXML(XML(assets.getAssetByName("custom_stack_height_xml").content)));
            _window.procedure = windowProcedure;
            _window.center();
            multiWalkCheckbox.addEventListener("WE_SELECTED",onMultiWalkChange);
            multiWalkCheckbox.addEventListener("WE_UNSELECTED",onMultiWalkChange);
            inputHeightField.addEventListener("WE_CHANGE",onInputHeightChange);
            inputHeightField.addEventListener("WE_UNFOCUS",onInputHeightUnfocus);
            inputHeightField.addEventListener("WE_UNFOCUSED",onInputHeightUnfocus);
         }
      }
      
      private function onMultiWalkChange(param1:_SafeCls_1884) : void
      {
         if(_ignoreCheckboxEvents)
         {
            return;
         }
         handler.container.connection.send(new _SafeCls_2880([_SafeStr_6628,currentHeight,multiWalkMode]));
      }
      
      public function open(param1:int, param2:Number, param3:Boolean, param4:Boolean) : void
      {
         _SafeStr_6628 = param1;
         param2 = Math.min(param2,80);
         resetInteractionState();
         if(_window == null)
         {
            createWindow();
         }
         walkTileContainer.visible = param3;
         if(param3)
         {
            _ignoreCheckboxEvents = true;
            if(param4)
            {
               multiWalkCheckbox.select();
            }
            else
            {
               multiWalkCheckbox.unselect();
            }
            _ignoreCheckboxEvents = false;
         }
         _window.height = param3 ? _window.limits.maxHeight : int(_window.limits.minHeight);
         var _loc5_:String = param3 ? "walk" : "stack";
         _SafeStr_7307 = param2;
         _window.caption = localizations.getLocalization("widget.custom." + _loc5_ + ".height.title");
         _window.findChildByName("height_text").caption = localizations.getLocalization("widget.custom." + _loc5_ + ".height.text");
         setInputHeightCaption(param2.toString());
         updateSlider();
         _window.visible = true;
      }
      
      public function hide() : void
      {
         if(_window == null)
         {
            return;
         }
         resetInteractionState();
         _window.visible = false;
      }
      
      private function destroyWindow() : void
      {
         if(_window)
         {
            cancelPendingSliderSend();
            multiWalkCheckbox.removeEventListener("WE_SELECTED",onMultiWalkChange);
            multiWalkCheckbox.removeEventListener("WE_UNSELECTED",onMultiWalkChange);
            inputHeightField.removeEventListener("WE_CHANGE",onInputHeightChange);
            inputHeightField.removeEventListener("WE_UNFOCUS",onInputHeightUnfocus);
            inputHeightField.removeEventListener("WE_UNFOCUSED",onInputHeightUnfocus);
            _window.procedure = null;
            _window.dispose();
            _window = null;
         }
         resetInteractionState();
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "button_floor_level":
                  cancelPendingSliderSend();
                  discardInputHeightEdit();
                  altitude = 0;
                  sendCurrentHeight();
                  break;
               case "button_above_stack":
                  cancelPendingSliderSend();
                  discardInputHeightEdit();
                  handler.container.connection.send(new _SafeCls_2880([_SafeStr_6628,-100]));
                  break;
               case "button_move_down":
                  cancelPendingSliderSend();
                  discardInputHeightEdit();
                  sendAdjacentHeightRequest(true);
                  break;
               case "button_move_up":
                  cancelPendingSliderSend();
                  discardInputHeightEdit();
                  sendAdjacentHeightRequest(false);
                  break;
               case "header_button_close":
                  destroyWindow();
                  break;
               case "slider":
                  discardInputHeightEdit();
                  sliderButton.x = clampSliderButtonX(WindowMouseEvent(param1).localX);
                  updateHeightSelection();
                  sendCurrentHeight();
                  _lastSliderSendTime = getTimer();
            }
         }
         else if(param1.type == "WME_DOWN")
         {
            var _loc3_:String = param2.name;
            if("slider_button" === _loc3_)
            {
               _SafeStr_5931 = true;
               discardInputHeightEdit();
               _SafeStr_6533 = false;
            }
         }
         else if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _loc3_ = param2.name;
            if("slider_button" === _loc3_)
            {
               _SafeStr_5931 = false;
               if(_SafeStr_6533)
               {
                  requestFinalSliderSend();
               }
            }
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            _loc3_ = param2.name;
            if("slider_button" === _loc3_)
            {
               discardInputHeightEdit();
               updateHeightSelection(true);
               sendCurrentHeight();
               _lastSliderSendTime = getTimer();
            }
         }
         else if(param1.type == "WE_RELOCATED")
         {
            _loc3_ = param2.name;
            if("slider_button" === _loc3_)
            {
               updateHeightSelection();
               if(_SafeStr_5931)
               {
                  _SafeStr_6533 = true;
                  queueSliderLiveSend();
               }
            }
         }
         else if(param1.type == "WKE_KEY_DOWN")
         {
            if(param2.name == "input_height")
            {
               if(WindowKeyboardEvent(param1).keyCode == 13)
               {
                  cancelPendingSliderSend();
                  _hasUnsavedInputChanges = false;
                  updateSlider();
                  sendCurrentHeight();
               }
            }
         }
      }
      
      private function sendCurrentHeight() : void
      {
         handler.container.connection.send(new _SafeCls_2880([_SafeStr_6628,currentHeight]));
      }
      
      private function sendAdjacentHeightRequest(param1:Boolean) : void
      {
         handler.container.connection.send(new _SafeCls_3040(_SafeStr_6628,param1));
      }
      
      private function get currentHeight() : int
      {
         return currentHeightValue * 100;
      }
      
      private function get multiWalkMode() : Boolean
      {
         return multiWalkCheckbox.isSelected;
      }
      
      private function updateSlider() : void
      {
         var _loc3_:Number = currentHeightValue;
         var _loc1_:Number = _loc3_ / 10;
         _loc1_ = Math.min(_loc1_,1);
         var _loc2_:Number = slider.width - 20;
         _window.procedure = null;
         sliderButton.x = _loc2_ * _loc1_;
         _window.procedure = windowProcedure;
      }
      
      private function updateHeightSelection(param1:Boolean = false) : void
      {
         var _loc4_:int = param1 ? 1 : 100;
         var _loc3_:Number = slider.width - 20;
         var _loc2_:Number = clampSliderButtonX(sliderButton.x) / _loc3_;
         var _loc5_:Number = _loc2_ * 10 * _loc4_;
         setInputHeightCaption((int(_loc5_) / (_loc4_ * 1)).toString());
      }
      
      private function get handler() : _SafeCls_3852
      {
         return _SafeStr_4574 as _SafeCls_3852;
      }
      
      private function set altitude(param1:Number) : void
      {
         if(_window != null)
         {
            setInputHeightCaption(param1.toString());
            updateSlider();
         }
      }
      
      public function updateHeight(param1:int, param2:Number) : void
      {
         if(_SafeStr_6628 == param1)
         {
            _SafeStr_7307 = param2;
            if(canApplyLiveHeight())
            {
               altitude = param2;
            }
         }
      }
      
      private function get walkTileContainer() : _SafeCls_1828
      {
         return _window.findChildByName("walktile_container") as _SafeCls_1828;
      }
      
      private function get multiWalkCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("multiwalk_checkbox") as _SafeCls_1857;
      }
      
      private function get inputHeightField() : ITextFieldWindow
      {
         return _window.findChildByName("input_height") as ITextFieldWindow;
      }
      
      private function get slider() : _SafeCls_1728
      {
         return _window.findChildByName("slider");
      }
      
      private function get sliderButton() : _SafeCls_1728
      {
         return _window.findChildByName("slider_button");
      }
      
      private function get currentHeightValue() : Number
      {
         var _loc1_:Number = parseFloat(inputHeightField.caption);
         return isNaN(_loc1_) ? 0 : _loc1_;
      }
      
      private function onInputHeightChange(param1:_SafeCls_1884) : void
      {
         if(_ignoreInputChangeEvents)
         {
            return;
         }
         _hasUnsavedInputChanges = true;
      }
      
      private function onInputHeightUnfocus(param1:_SafeCls_1884) : void
      {
         if(_hasUnsavedInputChanges && !isNaN(_SafeStr_7307))
         {
            altitude = _SafeStr_7307;
         }
         _hasUnsavedInputChanges = false;
      }
      
      private function queueSliderLiveSend() : void
      {
         _SafeStr_6414 = true;
         scheduleSliderSend();
      }
      
      private function requestFinalSliderSend() : void
      {
         _SafeStr_6386 = true;
         scheduleSliderSend();
      }
      
      private function scheduleSliderSend() : void
      {
         if(!_SafeStr_5129)
         {
            return;
         }
         var _loc1_:int = getTimer() - _lastSliderSendTime;
         if(_loc1_ >= 30)
         {
            sendPendingSliderHeight();
            return;
         }
         _SafeStr_5129.reset();
         _SafeStr_5129.delay = Math.max(1,30 - _loc1_);
         _SafeStr_5129.start();
      }
      
      private function onSliderSendTimer(param1:TimerEvent) : void
      {
         sendPendingSliderHeight();
      }
      
      private function sendPendingSliderHeight() : void
      {
         if(!_SafeStr_6414 && !_SafeStr_6386)
         {
            return;
         }
         sendCurrentHeight();
         _lastSliderSendTime = getTimer();
         _SafeStr_6414 = false;
         if(!_SafeStr_5931)
         {
            _SafeStr_6386 = false;
         }
      }
      
      private function cancelPendingSliderSend() : void
      {
         if(_SafeStr_5129)
         {
            _SafeStr_5129.reset();
         }
         _SafeStr_6414 = false;
         _SafeStr_6386 = false;
         _SafeStr_5931 = false;
         _SafeStr_6533 = false;
      }
      
      private function resetInteractionState() : void
      {
         cancelPendingSliderSend();
         _hasUnsavedInputChanges = false;
         _lastSliderSendTime = -30;
      }
      
      private function canApplyLiveHeight() : Boolean
      {
         return !_SafeStr_5931 && !_hasUnsavedInputChanges && !_SafeStr_6386 && !_SafeStr_6414;
      }
      
      private function discardInputHeightEdit() : void
      {
         _hasUnsavedInputChanges = false;
      }
      
      private function setInputHeightCaption(param1:String) : void
      {
         _ignoreInputChangeEvents = true;
         inputHeightField.caption = param1;
         _ignoreInputChangeEvents = false;
      }
      
      private function clampSliderButtonX(param1:Number) : Number
      {
         return Math.max(0,Math.min(param1,slider.width - 20));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2880 = "_-N29"
 * @identifier _SafeCls_3040 = "_-Wo"
 * @identifier _SafeCls_3852 = "_-42E"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_5129 = "_-5K"
 * @identifier _SafeStr_5931 = "_-o1s"
 * @identifier _SafeStr_6386 = "_-AG"
 * @identifier _SafeStr_6414 = "_-s1r"
 * @identifier _SafeStr_6533 = "_-4I"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_7307 = "_-91Y"
 */
