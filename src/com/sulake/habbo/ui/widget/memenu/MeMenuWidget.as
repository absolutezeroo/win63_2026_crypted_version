package com.sulake.habbo.ui.widget.memenu
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.MeMenuWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetAvatarEditorUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDanceUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetHabboClubUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetMiniMailUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPurseUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomEngineUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSettingsUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetToolbarClickedUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetTutorialEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEffectsUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetWaveUpdateEvent;
   import com.sulake.habbo.ui.widget.memenu.soundsettings.MeMenuSoundSettingsView;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMeMenuMessage;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MeMenuWidget extends RoomWidgetBase
   {
      
      public static const MAIN_VIEW:String = "me_menu_top_view";
      
      public static const MY_CLOTHES_VIEW:String = "me_menu_my_clothes_view";
      
      public static const _SafeStr_10966:String = "me_menu_dance_moves_view";
      
      public static const _SafeStr_11053:String = "me_menu_settings_view";
      
      public static const SOUND_SETTINGS_VIEW:String = "me_menu_sound_settings";
      
      private static const DEFAULT_VIEW_LOCATION_BOTTOM:Point = new Point(95,440);
      
      private var _SafeStr_4612:IMeMenuView;
      
      private var _SafeStr_4565:_SafeCls_1828;
      
      private var _SafeStr_8098:int = 0;
      
      private var _SafeStr_9886:int = 0;
      
      private var _SafeStr_10237:int = 0;
      
      private var _allowHabboClubDances:Boolean = false;
      
      private var _SafeStr_8408:int = 0;
      
      private var _SafeStr_7786:Boolean = false;
      
      private var _SafeStr_7727:Boolean = false;
      
      private var _SafeStr_5514:Boolean = false;
      
      private var _SafeStr_9010:Boolean = false;
      
      private var _SafeStr_9835:int = 0;
      
      private var _isGameMode:Boolean = false;
      
      private var _config:_SafeCls_49;
      
      private var _SafeStr_5971:int;
      
      public function MeMenuWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_49)
      {
         super(param1,param2,param3,param4);
         _config = param5;
         if(ExternalInterface.available)
         {
            _SafeStr_9010 = param5.getBoolean("client.minimail.embed.enabled");
         }
         (param1 as MeMenuWidgetHandler).widget = this;
         changeView("me_menu_top_view");
         hide();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide();
         if(_SafeStr_4612 != null)
         {
            _SafeStr_4612.dispose();
            _SafeStr_4612 = null;
         }
         _SafeStr_4565 = null;
         _config = null;
         super.dispose();
      }
      
      public function get handler() : MeMenuWidgetHandler
      {
         return _SafeStr_4574 as MeMenuWidgetHandler;
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _SafeStr_4565;
      }
      
      private function get mainContainer() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1742 = null;
         if(_SafeStr_4565 == null)
         {
            _loc1_ = _assets.getAssetByName("memenu");
            if(_loc1_)
            {
               _SafeStr_4565 = windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
            }
         }
         if(_SafeStr_4565)
         {
            return _SafeStr_4565.findChildByTag("MAIN_CONTENT") as _SafeCls_1828;
         }
         return null;
      }
      
      public function changeView(param1:String) : void
      {
         var _loc2_:IMeMenuView = null;
         switch(param1)
         {
            case "me_menu_top_view":
               _loc2_ = new MeMenuMainView(config);
               break;
            case "me_menu_dance_moves_view":
               _loc2_ = new MeMenuDanceView();
               break;
            case "me_menu_settings_view":
               _loc2_ = new MeMenuSettingsMenuView();
               break;
            case "me_menu_sound_settings":
               _loc2_ = new MeMenuSoundSettingsView();
               break;
            default:
               _SafeCls_51.log("Me Menu Change view: unknown view: " + param1);
         }
         if(_loc2_ != null)
         {
            if(_SafeStr_4612)
            {
               _SafeStr_4612.dispose();
               _SafeStr_4612 = null;
            }
            _SafeStr_4612 = _loc2_;
            _SafeStr_4612.init(this,param1);
            mainContainer.removeChildAt(0);
            mainContainer.addChildAt(_SafeStr_4612.window,0);
            _SafeStr_4565.visible = true;
            _SafeStr_4565.activate();
         }
         updateSize();
      }
      
      public function updateSize() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Rectangle = null;
         if(_SafeStr_4612 && _SafeStr_4612.window && _SafeStr_4565)
         {
            _loc1_ = 5;
            _SafeStr_4612.window.position = new Point(_loc1_,_loc1_);
            mainContainer.width = _SafeStr_4612.window.width + _loc1_ * 2;
            mainContainer.height = _SafeStr_4612.window.height + _loc1_ * 2;
            if(_config.getBoolean("simple.memenu.enabled") && handler && handler.container && handler.container.toolbar)
            {
               _loc2_ = handler.container.toolbar.getRect();
               _SafeStr_4565.x = _loc2_.right + _loc1_;
               _SafeStr_4565.y = _loc2_.bottom - _SafeStr_4565.height;
            }
            else
            {
               _SafeStr_4565.x = DEFAULT_VIEW_LOCATION_BOTTOM.x;
               _SafeStr_4565.y = DEFAULT_VIEW_LOCATION_BOTTOM.y - mainContainer.height;
            }
         }
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWMMUE_new_mini_mail",onMiniMailUpdate);
         param1.addEventListener("RWMMUE_unread_mini_mail",onMiniMailUpdate);
         param1.addEventListener("RWUE_WAVE",onWaveEvent);
         param1.addEventListener("RWUE_DANCE",onDanceEvent);
         param1.addEventListener("RWUEUE_UPDATE_EFFECTS",onUpdateEffects);
         param1.addEventListener("RWUE_REQUEST_ME_MENU_TOOLBAR_CLICKED",onToolbarClicked);
         param1.addEventListener("RWUE_AVATAR_EDITOR_CLOSED",onAvatarEditorClosed);
         param1.addEventListener("RWUE_HIDE_AVATAR_EDITOR",onHideAvatarEditor);
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",onAvatarDeselected);
         param1.addEventListener("RWBIUE_HABBO_CLUB",onHabboClubEvent);
         param1.addEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.addEventListener("RWSUE_SETTINGS",onSettingsUpdate);
         param1.addEventListener("HHTPNUFWE_AE_STARTED",onTutorialEvent);
         param1.addEventListener("HHTPNUFWE_AE_HIGHLIGHT",onTutorialEvent);
         param1.addEventListener("RWPUE_CREDIT_BALANCE",onCreditBalance);
         param1.addEventListener("RWREUE_NORMAL_MODE",onNormalMode);
         param1.addEventListener("RWREUE_GAME_MODE",onGameMode);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWUE_WAVE",onWaveEvent);
         param1.removeEventListener("RWUE_DANCE",onDanceEvent);
         param1.removeEventListener("RWUEUE_UPDATE_EFFECTS",onUpdateEffects);
         param1.removeEventListener("RWUE_REQUEST_ME_MENU_TOOLBAR_CLICKED",onToolbarClicked);
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",onAvatarDeselected);
         param1.removeEventListener("RWBIUE_HABBO_CLUB",onHabboClubEvent);
         param1.removeEventListener("RWUE_AVATAR_EDITOR_CLOSED",onHideAvatarEditor);
         param1.removeEventListener("RWUE_HIDE_AVATAR_EDITOR",onAvatarEditorClosed);
         param1.removeEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.removeEventListener("RWSUE_SETTINGS",onSettingsUpdate);
         param1.removeEventListener("HHTPNUFWE_AE_HIGHLIGHT",onTutorialEvent);
         param1.removeEventListener("HHTPNUFWE_AE_STARTED",onTutorialEvent);
         param1.removeEventListener("RWPUE_CREDIT_BALANCE",onCreditBalance);
         param1.removeEventListener("RWREUE_NORMAL_MODE",onNormalMode);
         param1.removeEventListener("RWREUE_NORMAL_MODE",onGameMode);
      }
      
      public function hide(param1:RoomWidgetRoomObjectUpdateEvent = null) : void
      {
         if(_SafeStr_4612 != null)
         {
            _SafeStr_4565.removeChild(_SafeStr_4612.window);
            _SafeStr_4612.dispose();
            _SafeStr_4612 = null;
         }
         _SafeStr_4565.visible = false;
         _SafeStr_5514 = false;
      }
      
      private function onUserInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         _SafeStr_5971 = param1.webID;
      }
      
      private function onSettingsUpdate(param1:RoomWidgetSettingsUpdateEvent) : void
      {
         if(!_SafeStr_5514)
         {
            return;
         }
         if(_SafeStr_4612.window.name == "me_menu_sound_settings")
         {
            (_SafeStr_4612 as MeMenuSoundSettingsView).updateSettings(param1);
         }
      }
      
      private function onTutorialEvent(param1:RoomWidgetTutorialEvent) : void
      {
         switch(param1.type)
         {
            case "HHTPNUFWE_AE_HIGHLIGHT":
               _SafeCls_51.log("* MeMenuWidget: onHighlightClothesIcon " + _SafeStr_5514 + " view: " + _SafeStr_4612.window.name);
               if(_SafeStr_5514 != true || _SafeStr_4612.window.name != "me_menu_top_view")
               {
                  return;
               }
               (_SafeStr_4612 as MeMenuMainView).setIconAssets("clothes_icon","me_menu_top_view","clothes_highlighter_blue");
               break;
            case "HHTPNUFWE_AE_STARTED":
               hide();
         }
      }
      
      private function onToolbarClicked(param1:RoomWidgetToolbarClickedUpdateEvent) : void
      {
         var _loc2_:RoomWidgetMeMenuMessage = null;
         if(_SafeStr_5514)
         {
            if(_SafeStr_4565 != null && WindowToggle.isHiddenByOtherWindows(_SafeStr_4565))
            {
               _SafeStr_4565.activate();
               return;
            }
            _SafeStr_5514 = false;
         }
         else
         {
            _SafeStr_5514 = true;
         }
         if(_SafeStr_5514)
         {
            _loc2_ = new RoomWidgetMeMenuMessage("RWMMM_MESSAGE_ME_MENU_OPENED");
            if(messageListener != null)
            {
               messageListener.processWidgetMessage(_loc2_);
            }
            changeView("me_menu_top_view");
         }
         else
         {
            hide();
         }
      }
      
      private function onUpdateEffects(param1:RoomWidgetUpdateEffectsUpdateEvent) : void
      {
         _SafeStr_7786 = false;
         for each(var _loc2_ in param1.effects)
         {
            if(_loc2_.isInUse)
            {
               _SafeStr_7786 = true;
            }
         }
      }
      
      private function onAvatarDeselected(param1:Event) : void
      {
         if(_SafeStr_4612 != null && _SafeStr_4612.window.name != "me_menu_my_clothes_view")
         {
            hide();
         }
      }
      
      private function onAvatarEditorClosed(param1:RoomWidgetAvatarEditorUpdateEvent) : void
      {
         if(_SafeStr_4612 != null && _SafeStr_4612.window.name == "me_menu_my_clothes_view")
         {
            changeView("me_menu_top_view");
         }
      }
      
      private function onHideAvatarEditor(param1:RoomWidgetAvatarEditorUpdateEvent) : void
      {
         if(_SafeStr_4612 != null && _SafeStr_4612.window.name == "me_menu_my_clothes_view")
         {
            changeView("me_menu_top_view");
         }
      }
      
      private function onWaveEvent(param1:RoomWidgetWaveUpdateEvent) : void
      {
         _SafeCls_51.log("[MeMenuWidget] Wave Event received");
      }
      
      private function onMiniMailUpdate(param1:RoomWidgetMiniMailUpdateEvent) : void
      {
         if(_SafeStr_4612)
         {
            _SafeStr_4612.updateUnseenItemCount("minimail",handler.container.messenger.getUnseenMiniMailMessageCount());
         }
      }
      
      private function onDanceEvent(param1:RoomWidgetDanceUpdateEvent) : void
      {
         _SafeCls_51.log("[MeMenuWidget] Dance Event received, style: " + param1.style);
      }
      
      private function onHabboClubEvent(param1:RoomWidgetHabboClubUpdateEvent) : void
      {
         var _loc2_:Boolean = param1.daysLeft != _SafeStr_8098;
         _SafeStr_8098 = param1.daysLeft;
         _SafeStr_9886 = param1.periodsLeft;
         _SafeStr_10237 = param1.pastPeriods;
         _allowHabboClubDances = param1.allowClubDances;
         _loc2_ ||= param1.clubLevel != _SafeStr_8408;
         _SafeStr_8408 = param1.clubLevel;
         if(_loc2_)
         {
            if(_SafeStr_4612 != null)
            {
               changeView(_SafeStr_4612.window.name);
            }
         }
      }
      
      private function onCreditBalance(param1:RoomWidgetPurseUpdateEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_9835 = param1.balance;
         localizations.registerParameter("widget.memenu.credits","credits",_SafeStr_9835.toString());
      }
      
      private function onNormalMode(param1:RoomWidgetRoomEngineUpdateEvent) : void
      {
         _isGameMode = false;
      }
      
      private function onGameMode(param1:RoomWidgetRoomEngineUpdateEvent) : void
      {
         _isGameMode = true;
      }
      
      public function get allowHabboClubDances() : Boolean
      {
         return _allowHabboClubDances;
      }
      
      public function get isHabboClubActive() : Boolean
      {
         return _SafeStr_8098 > 0;
      }
      
      public function get habboClubDays() : int
      {
         return _SafeStr_8098;
      }
      
      public function get habboClubPeriods() : int
      {
         return _SafeStr_9886;
      }
      
      public function get habboClubLevel() : int
      {
         return _SafeStr_8408;
      }
      
      public function get isMinimailEnabled() : Boolean
      {
         return _SafeStr_9010;
      }
      
      public function get config() : _SafeCls_49
      {
         return _config;
      }
      
      public function get hasEffectOn() : Boolean
      {
         return _SafeStr_7786;
      }
      
      public function get isDancing() : Boolean
      {
         return _SafeStr_7727;
      }
      
      public function set isDancing(param1:Boolean) : void
      {
         _SafeStr_7727 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get unreadMiniMailMessageCount() : int
      {
         return handler.container.messenger.getUnseenMiniMailMessageCount();
      }
      
      override public function release() : void
      {
         hide();
         super.release();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4612 = "_-V1B"
 * @identifier _SafeStr_5514 = "_-I2z"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7727 = "_-xv"
 * @identifier _SafeStr_7786 = "_-KW"
 * @identifier _SafeStr_8098 = "_-J1"
 * @identifier _SafeStr_8408 = "_-p1w"
 * @identifier _SafeStr_9010 = "_-Sb"
 * @identifier _SafeStr_9835 = "_-a1L"
 * @identifier _SafeStr_9886 = "_-d1F"
 * @identifier _SafeStr_10237 = "_-F1P"
 * @identifier _SafeStr_10966 = "_-U1a"
 * @identifier _SafeStr_11053 = "_-T1c"
 */
