package com.sulake.habbo.toolbar.extensions.settings
{
   import _SafePkg_2667._SafeCls_3067;
   import _SafePkg_2091._SafeCls_3911;
   import _SafePkg_2091._SafeCls_2539;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.toolbar.HabboToolbar;
   
   public class OtherSettingsView
   {
      
      private var _window:_SafeCls_1828;
      
      private var _toolbar:HabboToolbar;
      
      public function OtherSettingsView(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.dispose();
         _window = null;
      }
      
      private function createWindow() : void
      {
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("me_menu_other_settings_xml") as XmlAsset;
         _window = _toolbar.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_1828;
         _window.procedure = onButtonClicked;
         _SafeCls_1857(_window.findChildByName("ignore_room_invites_checkbox")).isSelected = _toolbar.messenger.getRoomInvitesIgnored();
         _SafeCls_1857(_window.findChildByName("disable_wired_whisper_checkbox")).isSelected = _toolbar.roomEvents.wiredWhisperDisabled;
         _window.findChildByName("disable_room_camera_follow").visible = _toolbar.getBoolean("room.camera.follow_user");
         if(_toolbar.getBoolean("room.camera.follow_user"))
         {
            _SafeCls_1857(_window.findChildByName("disable_room_camera_follow_checkbox")).isSelected = _toolbar.sessionDataManager.isRoomCameraFollowDisabled;
         }
         var _loc1_:Boolean = _toolbar.getBoolean("sms.identity.verification.enabled");
         var _loc5_:Boolean = _toolbar.getInteger("phone.verification.status",0) == 2;
         var _loc2_:Boolean = _toolbar.getInteger("phone.collection.status",0) == 2;
         var _loc6_:Boolean = _toolbar.getBoolean("sms.identity.verification.button.enabled");
         var _loc4_:Boolean = _toolbar.getInteger("phone.collection.status",0) == 0;
         var _loc7_:Boolean = _loc1_ && !_loc5_ && (_loc2_ || _loc6_ && _loc4_);
         _window.findChildByName("btn_reset_phone_number_collection").visible = _loc7_;
      }
      
      private function onButtonClicked(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:String = param2.name;
         switch(_loc3_)
         {
            case "back_btn":
               dispose();
               break;
            case "ignore_room_invites_checkbox":
               _toolbar.messenger.setRoomInvitesIgnored(_SafeCls_1857(_window.findChildByName("ignore_room_invites_checkbox")).isSelected);
               _toolbar.connection.send(new _SafeCls_2539(_toolbar.messenger.getRoomInvitesIgnored()));
               break;
            case "disable_wired_whisper_checkbox":
               _loc5_ = Boolean(_SafeCls_1857(_window.findChildByName("disable_wired_whisper_checkbox")).isSelected);
               _toolbar.roomEvents.wiredWhisperDisabled = _loc5_;
               break;
            case "disable_room_camera_follow_checkbox":
               _loc4_ = Boolean(_SafeCls_1857(_window.findChildByName("disable_room_camera_follow_checkbox")).isSelected);
               _toolbar.connection.send(new _SafeCls_3911(_loc4_));
               _toolbar.sessionDataManager.setRoomCameraFollowDisabled(_loc4_);
               break;
            case "btn_reset_phone_number_collection":
               _window.findChildByName("btn_reset_phone_number_collection").visible = false;
               _toolbar.connection.send(new _SafeCls_3067());
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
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
 * @identifier _SafeCls_2539 = "_-x1L"
 * @identifier _SafeCls_3067 = "_-qa"
 * @identifier _SafeCls_3911 = "_-W2O"
 * @identifier _SafePkg_2091 = "_-M1e"
 * @identifier _SafePkg_2667 = "_-A2C"
 */
