package com.sulake.habbo.toolbar.memenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.toolbar.ToolbarView;
   import com.sulake.habbo.toolbar.memenu.soundsettings.MeMenuSoundSettingsView;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.external.ExternalInterface;
   
   public class MeMenuSettingsMenuView
   {
      
      private var _SafeStr_4549:MeMenuController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4650:ToolbarView;
      
      private var _SafeStr_6594:MeMenuSoundSettingsView;
      
      public function MeMenuSettingsMenuView()
      {
         super();
      }
      
      public function init(param1:MeMenuController, param2:ToolbarView) : void
      {
         _SafeStr_4650 = param2;
         _SafeStr_4549 = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6594 != null)
         {
            _SafeStr_6594.dispose();
            _SafeStr_6594 = null;
         }
         _SafeStr_4549 = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function createWindow() : void
      {
         var _loc1_:XmlAsset = _SafeStr_4549.toolbar.assets.getAssetByName("me_menu_settings_menu_xml") as XmlAsset;
         if(_loc1_)
         {
            _window = _SafeStr_4549.toolbar.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
         }
         if(_window == null)
         {
            throw new Error("Failed to construct settings window from XML!");
         }
         _window.procedure = eventHandler;
         _window.x = _SafeStr_4650.window.width + 10;
         _window.y = _SafeStr_4650.window.bottom - _window.height;
         if(!ExternalInterface.available || _SafeStr_4549.toolbar.getProperty("has.identity") != "1")
         {
            _window.findChildByName("character_settings").disable();
         }
         else
         {
            _window.findChildByName("identity_text").visible = false;
         }
      }
      
      private function eventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "character_settings":
               HabboWebTools.openAvatars();
               break;
            case "sound_settings":
               _SafeStr_6594 = new MeMenuSoundSettingsView();
               _SafeStr_6594.init(this,_SafeStr_4650);
               _window.visible = false;
               break;
            case "back":
               _SafeStr_4549.window.visible = true;
               dispose();
         }
      }
      
      public function updateUnseenItemCount(param1:String, param2:int) : void
      {
      }
      
      public function get widget() : MeMenuController
      {
         return _SafeStr_4549;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4650 = "_-Z2v"
 * @identifier _SafeStr_6594 = "_-Qo"
 */
