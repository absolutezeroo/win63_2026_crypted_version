package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_2206._SafeCls_2785;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CitizenshipPopupController implements _SafeCls_47
   {
      
      private var _habboTalent:HabboTalent;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7317:_SafeCls_2134;
      
      private var _SafeStr_9349:Boolean;
      
      public function CitizenshipPopupController(param1:HabboTalent)
      {
         super();
         _habboTalent = param1;
         _SafeStr_7317 = new _SafeCls_2134(onRoomEnter);
         _habboTalent.communicationManager.addHabboConnectionMessageEvent(_SafeStr_7317);
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         var _loc2_:Timer = null;
         if(_habboTalent.newIdentity && !_SafeStr_9349 && _habboTalent.getBoolean("new.user.citizenship.popup.enabled"))
         {
            _loc2_ = new Timer(10000,1);
            _loc2_.addEventListener("timer",onCitizenshipPopup);
            _loc2_.start();
         }
      }
      
      private function onCitizenshipPopup(param1:TimerEvent) : void
      {
         removeRoomEnterListener();
         show();
         _SafeStr_9349 = true;
      }
      
      private function removeRoomEnterListener() : void
      {
         if(_habboTalent != null && !_habboTalent.disposed)
         {
            _habboTalent.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_7317);
         }
         _SafeStr_7317 = null;
      }
      
      public function show() : void
      {
         hide();
         _SafeStr_4929 = _habboTalent.getModalXmlWindow("citizenship_welcome");
         _SafeStr_4929.rootWindow.procedure = onWindowEvent;
         _SafeCls_1828(_SafeStr_4929.rootWindow).findChildByName("header_button_close").visible = false;
      }
      
      private function hide() : void
      {
         if(_SafeStr_4929 != null && !_SafeStr_4929.disposed)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            hide();
            removeRoomEnterListener();
            _habboTalent = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_SafeStr_4929 == null || Boolean(_SafeStr_4929.disposed) || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "postpone_citizenship":
               hide();
               break;
            case "show_citizenship":
               hide();
               _habboTalent.tracking.trackTalentTrackOpen("citizenship","citizenshippopup");
               _habboTalent.send(new _SafeCls_2785("citizenship"));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2785 = "_-y18"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2206 = "_-y2"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_7317 = "_-ON"
 * @identifier _SafeStr_9349 = "_-P2Q"
 */
