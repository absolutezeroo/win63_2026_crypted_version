package com.sulake.habbo.toolbar.extensions.settings
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.toolbar.HabboToolbar;
   
   public class ChatSettingsView
   {
      
      private var _window:_SafeCls_1828;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_6095:_SafeCls_2308;
      
      private var _SafeStr_5979:_SafeCls_2308;
      
      private var _SafeStr_6131:_SafeCls_2308;
      
      private var _SafeStr_7863:Boolean;
      
      public function ChatSettingsView(param1:HabboToolbar)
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
         saveSettings();
         _window.dispose();
         _window = null;
         _SafeStr_6095 = null;
         _SafeStr_5979 = null;
         _SafeStr_6131 = null;
      }
      
      private function createWindow() : void
      {
         var _loc1_:XmlAsset = _toolbar.assets.getAssetByName("toolbar_chat_settings_xml") as XmlAsset;
         _window = _toolbar.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
         _window.procedure = onWindowEvent;
         _SafeStr_6095 = _window.findChildByName("chat_mode") as _SafeCls_2308;
         _SafeStr_5979 = _window.findChildByName("chat_bubble_width") as _SafeCls_2308;
         _SafeStr_6131 = _window.findChildByName("chat_scroll_speed") as _SafeCls_2308;
         _SafeStr_6095.addEventListener("WE_SELECTED",onDropMenuSelectionChanged);
         _SafeStr_5979.addEventListener("WE_SELECTED",onDropMenuSelectionChanged);
         _SafeStr_6131.addEventListener("WE_SELECTED",onDropMenuSelectionChanged);
         _SafeStr_7863 = true;
         populateTexts();
         populateDropMenus();
         updateSelections();
         _SafeStr_7863 = false;
      }
      
      private function populateTexts() : void
      {
         ITextWindow(_window.findChildByName("settings_title")).caption = localize("toolbar.chat.settings.title","Chat settings");
         ITextWindow(_window.findChildByName("chat_settings_info")).caption = localize("toolbar.chat.settings.info","Choose how chat appears for you.");
         ITextWindow(_window.findChildByName("chat_mode_label")).caption = localize("toolbar.chat.settings.mode","Chat mode");
         ITextWindow(_window.findChildByName("chat_bubble_width_label")).caption = localize("toolbar.chat.settings.bubble_width","Bubble width");
         ITextWindow(_window.findChildByName("chat_scroll_speed_label")).caption = localize("toolbar.chat.settings.scroll_speed","Scroll speed");
      }
      
      private function populateDropMenus() : void
      {
         _SafeStr_6095.populate([localize("navigator.roomsettings.chat.mode.free.flow","Free flow"),localize("navigator.roomsettings.chat.mode.line.by.line","Line by line")]);
         _SafeStr_5979.populate([localize("navigator.roomsettings.chat.bubbles.width.wide","Wide"),localize("navigator.roomsettings.chat.bubbles.width.normal","Normal"),localize("navigator.roomsettings.chat.bubbles.width.thin","Thin")]);
         _SafeStr_6131.populate([localize("navigator.roomsettings.chat.speed.fast","Fast"),localize("navigator.roomsettings.chat.speed.normal","Normal"),localize("navigator.roomsettings.chat.speed.slow","Slow")]);
      }
      
      private function updateSelections() : void
      {
         if(_toolbar.freeFlowChat == null)
         {
            return;
         }
         _SafeStr_6095.selection = _toolbar.freeFlowChat.chatMode;
         _SafeStr_5979.selection = _toolbar.freeFlowChat.chatBubbleWidth;
         _SafeStr_6131.selection = _toolbar.freeFlowChat.chatScrollSpeed;
      }
      
      private function saveSettings() : void
      {
         if(_toolbar == null || _toolbar.freeFlowChat == null || _SafeStr_6095 == null || _SafeStr_5979 == null || _SafeStr_6131 == null)
         {
            return;
         }
         _toolbar.freeFlowChat.updateChatPreferences(clampSelection(_SafeStr_6095.selection,0),clampSelection(_SafeStr_5979.selection,1),clampSelection(_SafeStr_6131.selection,1));
      }
      
      private function clampSelection(param1:int, param2:int) : int
      {
         return param1 >= 0 ? param1 : param2;
      }
      
      private function onDropMenuSelectionChanged(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_7863)
         {
            return;
         }
         saveSettings();
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2.name == "back_btn")
         {
            dispose();
         }
      }
      
      private function localize(param1:String, param2:String) : String
      {
         return _toolbar.localization != null ? _toolbar.localization.getLocalization(param1,param2) : param2;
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
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeStr_5979 = "_-X2X"
 * @identifier _SafeStr_6095 = "_-Yi"
 * @identifier _SafeStr_6131 = "_-FO"
 * @identifier _SafeStr_7863 = "_-b1W"
 */
