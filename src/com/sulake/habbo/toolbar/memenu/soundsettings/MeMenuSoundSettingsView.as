package com.sulake.habbo.toolbar.memenu.soundsettings
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.toolbar.ToolbarView;
   import com.sulake.habbo.toolbar.memenu.MeMenuController;
   import com.sulake.habbo.toolbar.memenu.MeMenuSettingsMenuView;
   import flash.display.BitmapData;
   
   public class MeMenuSoundSettingsView
   {
      
      private var _SafeStr_4549:MeMenuSettingsMenuView;
      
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
      
      private var _SafeStr_4650:ToolbarView;
      
      public function MeMenuSoundSettingsView()
      {
         super();
      }
      
      public function init(param1:MeMenuSettingsMenuView, param2:ToolbarView) : void
      {
         _SafeStr_4650 = param2;
         _SafeStr_4549 = param1;
         createWindow();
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
      
      public function updateSettings() : void
      {
         _genericVolume = _SafeStr_4549.widget.toolbar.soundManager.genericVolume;
         _furniVolume = _SafeStr_4549.widget.toolbar.soundManager.furniVolume;
         _traxVolume = _SafeStr_4549.widget.toolbar.soundManager.traxVolume;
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
      
      private function createWindow() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         var _loc3_:int = 0;
         var _loc2_:XmlAsset = _SafeStr_4549.widget.toolbar.assets.getAssetByName("me_menu_sound_settings_xml") as XmlAsset;
         _window = _SafeStr_4549.widget.toolbar.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
         _window.x = _SafeStr_4650.window.width + 10;
         _window.y = _SafeStr_4650.window.bottom - _window.height;
         _loc3_ = 0;
         while(_loc3_ < _window.numChildren)
         {
            _loc1_ = _window.getChildAt(_loc3_);
            _loc1_.addEventListener("WME_CLICK",onButtonClicked);
            _loc3_++;
         }
         _SafeStr_6213 = new MeMenuSoundSettingsItem(this,0,uiVolumeContainer);
         _SafeStr_6199 = new MeMenuSoundSettingsItem(this,1,furniVolumeContainer);
         _SafeStr_6274 = new MeMenuSoundSettingsItem(this,2,traxVolumeContainer);
         updateSettings();
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         var _loc3_:String = _loc2_.name;
         _SafeCls_51.log(_loc3_);
         var _loc4_:String = _loc3_;
         if("back_btn" !== _loc4_)
         {
            _SafeCls_51.log("Me Menu Settings View: unknown button: " + _loc3_);
         }
         else
         {
            _SafeStr_4549.window.visible = true;
            dispose();
         }
      }
      
      public function saveVolume(param1:Number, param2:Number, param3:Number, param4:Boolean = true) : void
      {
         var _loc6_:Number = param2 != -1 ? param2 : _furniVolume;
         var _loc5_:Number = param1 != -1 ? param1 : _genericVolume;
         var _loc7_:Number = param3 != -1 ? param3 : _traxVolume;
         if(param4)
         {
            if(_SafeStr_4549 == null)
            {
               return;
            }
            _SafeStr_4549.widget.toolbar.soundManager.furniVolume = _loc6_;
            _SafeStr_4549.widget.toolbar.soundManager.genericVolume = _loc5_;
            _SafeStr_4549.widget.toolbar.soundManager.traxVolume = _loc7_;
         }
         else
         {
            _SafeStr_4549.widget.toolbar.soundManager.previewVolume(_loc5_,_loc6_,_loc7_);
         }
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
      
      public function get widget() : MeMenuController
      {
         return _SafeStr_4549.widget;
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
 * @identifier _SafeStr_4650 = "_-Z2v"
 * @identifier _SafeStr_6199 = "_-M1f"
 * @identifier _SafeStr_6213 = "_-R2a"
 * @identifier _SafeStr_6274 = "_-p1O"
 */
