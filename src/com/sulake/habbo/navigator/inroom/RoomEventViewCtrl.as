package com.sulake.habbo.navigator.inroom
{
   import _SafePkg_1719._SafeCls_2955;
   import _SafePkg_1767._SafeCls_3880;
   import _SafePkg_2008._SafeCls_3687;
   import _SafePkg_1804._SafeCls_3653;
   import _SafePkg_1804._SafeCls_2616;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.TextFieldManager;
   import com.sulake.habbo.navigator._SafeCls_94;
   
   public class RoomEventViewCtrl implements _SafeCls_47
   {
      
      private var _navigator:_SafeCls_94;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5448:TextFieldManager;
      
      private var _SafeStr_5620:TextFieldManager;
      
      public function RoomEventViewCtrl(param1:_SafeCls_94)
      {
         super();
         _navigator = param1;
      }
      
      public function dispose() : void
      {
         _navigator = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_5448 = null;
         _SafeStr_5620 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function show() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            _window.visible = false;
            return;
         }
         prepareWindow();
         clearErrors();
         var _loc1_:_SafeCls_3687 = _navigator.data.roomEventData;
         if(_loc1_ == null)
         {
            createEvent();
         }
         else
         {
            editEvent(_loc1_);
         }
         _window.visible = true;
         _window.activate();
      }
      
      private function editEvent(param1:_SafeCls_3687) : void
      {
         _window.caption = _navigator.getText("navigator.eventsettings.editcaption");
         _SafeStr_5448.setText(param1.eventName);
         _SafeStr_5620.setText(param1.eventDescription);
      }
      
      private function createEvent() : void
      {
         _window.caption = _navigator.getText("navigator.createevent");
         _SafeStr_5620.goBackToInitialState();
         _SafeStr_5448.goBackToInitialState();
      }
      
      private function getInput(param1:String) : ITextFieldWindow
      {
         return ITextFieldWindow(_window.findChildByName(param1));
      }
      
      private function onClose(param1:_SafeCls_1884) : void
      {
         close();
      }
      
      private function save() : void
      {
         var _loc1_:int = _navigator.data.roomEventData.adId;
         var _loc3_:String = _SafeStr_5448.getText();
         var _loc2_:String = _SafeStr_5620.getText();
         if(!isMandatoryFieldsFilled())
         {
            return;
         }
         _navigator.send(new _SafeCls_3653(_loc1_,_loc3_,_loc2_));
      }
      
      private function onEndButtonClick(param1:_SafeCls_1884) : void
      {
         _navigator.send(new _SafeCls_2616(_navigator.data.roomEventData.adId));
         close();
      }
      
      private function onCancelButtonClick(param1:_SafeCls_1884) : void
      {
         close();
      }
      
      private function onUnfocus(param1:_SafeCls_1884) : void
      {
         if(_navigator.data.roomEventData != null)
         {
            save();
         }
      }
      
      private function onRoomAdError(param1:_SafeCls_3880) : void
      {
         this.clearErrors();
         var _loc2_:_SafeCls_2955 = param1.getParser();
         var _loc3_:int = _loc2_.errorCode;
         if(_loc3_ == 0)
         {
            _SafeStr_5448.displayError(_navigator.getText("roomad.error.0.description"));
            _SafeStr_5448.setText(_loc2_.filteredText);
         }
         else if(_loc3_ == 1)
         {
            _SafeStr_5620.displayError(_navigator.getText("roomad.error.0.description"));
            _SafeStr_5620.setText(_loc2_.filteredText);
         }
      }
      
      private function isMandatoryFieldsFilled() : Boolean
      {
         this.clearErrors();
         if(!_SafeStr_5448.checkMandatory(_navigator.getText("navigator.eventsettings.nameerr")))
         {
            return false;
         }
         return true;
      }
      
      private function clearErrors() : void
      {
         _SafeStr_5448.clearErrors();
         _SafeStr_5620.clearErrors();
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_navigator.getXmlWindow("iro_event_settings"));
         addMouseClickListener(_window.findChildByTag("close"),onClose);
         _SafeStr_5448 = new TextFieldManager(_navigator,getInput("event_name"),25);
         _SafeStr_5620 = new TextFieldManager(_navigator,getInput("event_desc"),100);
         _SafeStr_5448.input.addEventListener("WE_UNFOCUSED",onUnfocus);
         _SafeStr_5620.input.addEventListener("WE_UNFOCUSED",onUnfocus);
         _navigator.communication.addHabboConnectionMessageEvent(new _SafeCls_3880(onRoomAdError));
         _window.center();
      }
      
      private function addMouseClickListener(param1:_SafeCls_1728, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function find(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc2_ == null)
         {
            throw new Error("Window element with name: " + param1 + " cannot be found!");
         }
         return _loc2_;
      }
      
      private function prepareEventTypes() : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc1_:String = null;
         var _loc3_:Array = [];
         _loc2_ = 1;
         while(_loc2_ < 100)
         {
            _loc4_ = "roomevent_type_" + _loc2_;
            _loc1_ = _navigator.getText(_loc4_);
            if(_loc1_ == null || _loc1_ == _loc4_)
            {
               break;
            }
            _loc3_.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2616 = "_-R1l"
 * @identifier _SafeCls_2955 = "_-11v"
 * @identifier _SafeCls_3653 = "_-A24"
 * @identifier _SafeCls_3687 = "_-G16"
 * @identifier _SafeCls_3880 = "_-Al"
 * @identifier _SafePkg_1719 = "_-81e"
 * @identifier _SafePkg_1767 = "_-C1w"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5448 = "_-u1C"
 * @identifier _SafeStr_5620 = "_-a1U"
 */
