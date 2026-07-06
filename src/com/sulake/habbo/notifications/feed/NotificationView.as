package com.sulake.habbo.notifications.feed
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.notifications.feed.view.content.FeedEntity;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_2446;
   import com.sulake.habbo.notifications.feed.view.pane.AbstractPane;
   import com.sulake.habbo.notifications.feed.view.pane.InfoPane;
   import com.sulake.habbo.notifications.feed.view.pane.NotificationsPane;
   import com.sulake.habbo.notifications.feed.view.pane.SettingsPane;
   import com.sulake.habbo.notifications.feed.view.pane.StatusPane;
   import com.sulake.habbo.notifications.feed.view.pane.StreamPane;
   import com.sulake.habbo.notifications.feed.view.pane._SafeCls_4036;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class NotificationView
   {
      
      public static const VIEW_PANE_FEEDS:String = "pane_feeds";
      
      public static const VIEW_PANE_NOTIFICATIONS:String = "pane_notifications";
      
      public static const VIEW_PANE_STREAM:String = "pane_stream";
      
      public static const VIEW_PANE_SETTINGS:String = "pane_settings";
      
      public static const VIEW_PANE_INFO:String = "pane_info";
      
      public static const VIEW_PANE_STATUS:String = "pane_status";
      
      private static const _SafeStr_10943:String = "settings_toggle";
      
      private static const ELEMENT_INFO:String = "info_toggle";
      
      private var _SafeStr_5790:StateController;
      
      private var _SafeStr_4617:HabboNotifications;
      
      private var _SafeStr_4593:NotificationController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4919:_SafeCls_481;
      
      public function NotificationView(param1:NotificationController, param2:HabboNotifications)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4617 = param2;
         _SafeStr_5790 = new StateController();
         FeedEntity.assignHandles(windowManager,assets,localization,param1);
         setupUserInterface();
         closePaneLevel(2);
         switchToPane("pane_notifications");
         setVisibilityState(1);
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_4919)
         {
            for each(var _loc1_ in _SafeStr_4919)
            {
               _loc1_.dispose();
            }
            _SafeStr_4919.dispose();
            _SafeStr_4919 = null;
         }
         FeedEntity.removeHandles();
         _SafeStr_4593 = null;
         _SafeStr_5790 = null;
         _SafeStr_4617 = null;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _SafeStr_4617.windowManager;
      }
      
      public function get assets() : _SafeCls_76
      {
         return _SafeStr_4617.assets;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _SafeStr_4617.localization;
      }
      
      public function get controller() : NotificationController
      {
         return _SafeStr_4593;
      }
      
      private function setupUserInterface() : void
      {
         if(_window)
         {
            return;
         }
         _window = _SafeStr_4617.windowManager.buildFromXML(_SafeStr_4617.assets.getAssetByName("feed_display_xml").content as XML) as _SafeCls_1828;
         _window.height = _window.desktop.height;
         _window.setParamFlag(64);
         _window.setParamFlag(2048);
         _window.findChildByName("settings_toggle").addEventListener("WME_CLICK",onSettingsToggle);
         _window.findChildByName("info_toggle").addEventListener("WME_CLICK",onInfoToggle);
         _SafeStr_4919 = new _SafeCls_481();
         _SafeStr_4919.add("pane_notifications",new NotificationsPane("pane_notifications",this,_window.findChildByName("pane_notifications") as _SafeCls_1828));
         _SafeStr_4919.add("pane_stream",new StreamPane("pane_stream",this,_window.findChildByName("pane_stream") as _SafeCls_1828));
         _SafeStr_4919.add("pane_info",new InfoPane("pane_info",this,_window.findChildByName("pane_info") as _SafeCls_1828));
         _SafeStr_4919.add("pane_settings",new SettingsPane("pane_settings",this,_window.findChildByName("pane_settings") as _SafeCls_1828));
         _SafeStr_4919.add("pane_status",new StatusPane("pane_status",this,_window.findChildByName("pane_status") as _SafeCls_1828));
      }
      
      public function toggleMinimized() : void
      {
         switch(_SafeStr_5790.currentState() - 1)
         {
            case 0:
               setVisibilityState(2);
               break;
            case 1:
               setVisibilityState(1);
         }
      }
      
      public function setVisibilityState(param1:int) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc3_:int = _SafeStr_5790.requestState(param1);
         switch(_loc3_)
         {
            case 0:
               _window.x = _window.desktop.width;
               _window.visible = false;
               break;
            case 1:
               _window.visible = true;
               _loc2_ = _window.findChildByName("main_view") as _SafeCls_1828;
               _window.x = _window.desktop.width - (_window.width - _loc2_.width);
               break;
            case 2:
               _window.visible = true;
               _window.x = _window.desktop.width - _window.width;
         }
      }
      
      public function setViewEnabled(param1:Boolean) : void
      {
         _SafeStr_5790.setEnabled(param1);
         setVisibilityState(_SafeStr_5790.currentState());
      }
      
      public function setGameMode(param1:Boolean) : void
      {
         _SafeStr_5790.setGameMode(param1);
         setVisibilityState(_SafeStr_5790.currentState());
      }
      
      public function switchToPane(param1:String) : void
      {
         var _loc2_:_SafeCls_4036 = _SafeStr_4919.getValue(param1);
         if(!_loc2_)
         {
            return;
         }
         closePaneLevel(_loc2_.paneLevel);
         _loc2_.isVisible = true;
      }
      
      public function closePaneLevel(param1:int) : void
      {
         for each(var _loc2_ in _SafeStr_4919)
         {
            if(_loc2_.paneLevel == param1)
            {
               _loc2_.isVisible = false;
            }
         }
      }
      
      public function addNotificationFeedItem(param1:int, param2:_SafeCls_2446) : void
      {
         (_SafeStr_4919.getValue("pane_notifications") as NotificationsPane).addItem(param1,param2);
      }
      
      public function addStreamFeedItem(param1:_SafeCls_2446) : void
      {
         (_SafeStr_4919.getValue("pane_stream") as StreamPane).addItem(param1);
      }
      
      public function removeStreamItems() : void
      {
      }
      
      private function onSettingsToggle(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_4036 = _SafeStr_4919.getValue("pane_settings") as _SafeCls_4036;
         if(_loc2_)
         {
            if(_loc2_.isVisible)
            {
               closePaneLevel(2);
            }
            else
            {
               switchToPane("pane_settings");
            }
         }
      }
      
      private function onInfoToggle(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_4036 = _SafeStr_4919.getValue("pane_info") as _SafeCls_4036;
         if(_loc2_)
         {
            if(_loc2_.isVisible)
            {
               closePaneLevel(2);
            }
            else
            {
               switchToPane("pane_info");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2446 = "_-G2V"
 * @identifier _SafeCls_4036 = "_-e1V"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4919 = "_-fr"
 * @identifier _SafeStr_5790 = "_-ME"
 * @identifier _SafeStr_10943 = "_-q16"
 */
