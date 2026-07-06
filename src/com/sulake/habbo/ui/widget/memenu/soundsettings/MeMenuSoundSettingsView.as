package com.sulake.habbo.ui.widget.memenu.soundsettings
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSettingsUpdateEvent;
   import com.sulake.habbo.ui.widget.memenu.IMeMenuView;
   import com.sulake.habbo.ui.widget.memenu.MeMenuWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetSettingsMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetStoreSettingsMessage;
   import flash.display.BitmapData;
   
   public class MeMenuSoundSettingsView implements IMeMenuView
   {
      
      private var _SafeStr_4549:MeMenuWidget;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6213:MeMenuSoundSettingsItem;
      
      private var _SafeStr_6199:MeMenuSoundSettingsItem;
      
      private var _SafeStr_6274:MeMenuSoundSettingsItem;
      
      private var _soundsOffIconColor:BitmapData;
      
      private var _soundsOffIconWhite:BitmapData;
      
      private var _soundsOnIconColor:BitmapData;
      
      private var _soundsOnIconWhite:BitmapData;
      
      private var _genericVolume:Number = 1;
      
      private var _furniVolume:Number = 1;
      
      private var _traxVolume:Number = 1;
      
      public function MeMenuSoundSettingsView()
      {
         super();
      }
      
      public function init(param1:MeMenuWidget, param2:String) : void
      {
         _SafeStr_4549 = param1;
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         saveVolume(_genericVolume,_furniVolume,_traxVolume);
         _SafeStr_4549 = null;
         if(_window != null)
         {
            _window.dispose();
         }
         _window = null;
         if(_SafeStr_6213 != null)
         {
            _SafeStr_6213.dispose();
         }
         _SafeStr_6213 = null;
         if(_SafeStr_6199 != null)
         {
            _SafeStr_6199.dispose();
         }
         _SafeStr_6199 = null;
         if(_SafeStr_6274 != null)
         {
            _SafeStr_6274.dispose();
         }
         _SafeStr_6274 = null;
         if(_soundsOffIconColor)
         {
            _soundsOffIconColor.dispose();
            _soundsOffIconColor = null;
         }
         if(_soundsOffIconWhite)
         {
            _soundsOffIconWhite.dispose();
            _soundsOffIconWhite = null;
         }
         if(_soundsOnIconColor)
         {
            _soundsOnIconColor.dispose();
            _soundsOnIconColor = null;
         }
         if(_soundsOnIconWhite)
         {
            _soundsOnIconWhite.dispose();
            _soundsOnIconWhite = null;
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function updateSettings(param1:RoomWidgetSettingsUpdateEvent) : void
      {
         _genericVolume = param1.uiVolume;
         _furniVolume = param1.furniVolume;
         _traxVolume = param1.traxVolume;
         if(_SafeStr_6213 != null)
         {
            _SafeStr_6213.setValue(_genericVolume);
         }
         if(_SafeStr_6199 != null)
         {
            _SafeStr_6199.setValue(_furniVolume);
         }
         if(_SafeStr_6274 != null)
         {
            _SafeStr_6274.setValue(_traxVolume);
         }
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc5_:int = 0;
         var _loc4_:BitmapDataAsset = null;
         var _loc3_:XmlAsset = _SafeStr_4549.assets.getAssetByName("memenu_settings") as XmlAsset;
         if(_loc3_)
         {
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_1828;
         }
         if(_window == null)
         {
            throw new Error("Failed to construct sound settings window from XML!");
         }
         _window.name = param1;
         _loc5_ = 0;
         while(_loc5_ < _window.numChildren)
         {
            _loc2_ = _window.getChildAt(_loc5_);
            _loc2_.addEventListener("WME_CLICK",onButtonClicked);
            _loc5_++;
         }
         _loc4_ = _SafeStr_4549.assets.getAssetByName("sounds_off_color") as BitmapDataAsset;
         if(_loc4_ != null && _loc4_.content != null)
         {
            _soundsOffIconColor = (_loc4_.content as BitmapData).clone();
         }
         _loc4_ = _SafeStr_4549.assets.getAssetByName("sounds_off_white") as BitmapDataAsset;
         if(_loc4_ != null && _loc4_.content != null)
         {
            _soundsOffIconWhite = (_loc4_.content as BitmapData).clone();
         }
         _loc4_ = _SafeStr_4549.assets.getAssetByName("sounds_on_color") as BitmapDataAsset;
         if(_loc4_ != null && _loc4_.content != null)
         {
            _soundsOnIconColor = (_loc4_.content as BitmapData).clone();
         }
         _loc4_ = _SafeStr_4549.assets.getAssetByName("sounds_on_white") as BitmapDataAsset;
         if(_loc4_ != null && _loc4_.content != null)
         {
            _soundsOnIconWhite = (_loc4_.content as BitmapData).clone();
         }
         _SafeStr_6213 = new MeMenuSoundSettingsItem(this,0,uiVolumeContainer);
         _SafeStr_6199 = new MeMenuSoundSettingsItem(this,1,furniVolumeContainer);
         _SafeStr_6274 = new MeMenuSoundSettingsItem(this,2,traxVolumeContainer);
         _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetGetSettingsMessage("RWGSM_GET_SETTINGS"));
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         var _loc3_:String = _loc2_.name;
         var _loc4_:String = _loc3_;
         if("back_btn" !== _loc4_)
         {
            _SafeCls_51.log("Me Menu Settings View: unknown button: " + _loc3_);
         }
         else
         {
            _SafeStr_4549.changeView("me_menu_settings_view");
         }
      }
      
      public function saveVolume(param1:Number, param2:Number, param3:Number, param4:Boolean = true) : void
      {
         var _loc5_:RoomWidgetStoreSettingsMessage = null;
         if(param4)
         {
            _loc5_ = new RoomWidgetStoreSettingsMessage("RWSSM_STORE_SOUND");
         }
         else
         {
            _loc5_ = new RoomWidgetStoreSettingsMessage("RWSSM_PREVIEW_SOUND");
         }
         _loc5_.genericVolume = param1 != -1 ? param1 : _genericVolume;
         _loc5_.furniVolume = param2 != -1 ? param2 : _furniVolume;
         _loc5_.traxVolume = param3 != -1 ? param3 : _traxVolume;
         _SafeStr_4549.messageListener.processWidgetMessage(_loc5_);
      }
      
      public function updateUnseenItemCount(param1:String, param2:int) : void
      {
      }
      
      public function get uiVolumeContainer() : _SafeCls_1828
      {
         return _window.findChildByName("ui_volume_container") as _SafeCls_1828;
      }
      
      public function get furniVolumeContainer() : _SafeCls_1828
      {
         return _window.findChildByName("furni_volume_container") as _SafeCls_1828;
      }
      
      public function get traxVolumeContainer() : _SafeCls_1828
      {
         return _window.findChildByName("trax_volume_container") as _SafeCls_1828;
      }
      
      public function get widget() : MeMenuWidget
      {
         return _SafeStr_4549;
      }
      
      public function get soundsOffIconColor() : BitmapData
      {
         return _soundsOffIconColor;
      }
      
      public function get soundsOffIconWhite() : BitmapData
      {
         return _soundsOffIconWhite;
      }
      
      public function get soundsOnIconColor() : BitmapData
      {
         return _soundsOnIconColor;
      }
      
      public function get soundsOnIconWhite() : BitmapData
      {
         return _soundsOnIconWhite;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6199 = "_-M1f"
 * @identifier _SafeStr_6213 = "_-R2a"
 * @identifier _SafeStr_6274 = "_-p1O"
 */
