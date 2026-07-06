package com.sulake.habbo.ui.widget.memenu.soundsettings
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   
   public class MeMenuSoundSettingsItem implements _SafeCls_47
   {
      
      public static const TYPE_UI_VOLUME:int = 0;
      
      public static const TYPE_FURNI_VOLUME:int = 1;
      
      public static const TYPE_TRAX_VOLUME:int = 2;
      
      private var _SafeStr_4778:int;
      
      private var _volume:Number;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5849:MeMenuSoundSettingsSlider;
      
      private var _SafeStr_5091:MeMenuSoundSettingsView;
      
      public function MeMenuSoundSettingsItem(param1:MeMenuSoundSettingsView, param2:int, param3:_SafeCls_1828)
      {
         var _loc4_:_SafeCls_1728 = null;
         super();
         _SafeStr_4778 = param2;
         _SafeStr_5091 = param1;
         _window = param3;
         _SafeStr_5849 = new MeMenuSoundSettingsSlider(this,_window.findChildByName("volume_container") as _SafeCls_1828,_SafeStr_5091.widget.assets,0,1);
         _loc4_ = _window.findChildByName("sounds_off");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onButtonClicked);
            _loc4_.addEventListener("WME_OVER",onButtonOver);
            _loc4_.addEventListener("WME_OUT",onButtonOut);
         }
         _loc4_ = _window.findChildByName("sounds_on");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onButtonClicked);
            _loc4_.addEventListener("WME_OVER",onButtonOver);
            _loc4_.addEventListener("WME_OUT",onButtonOut);
         }
         updateSoundIcons();
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_5849)
            {
               _SafeStr_5849.dispose();
               _SafeStr_5849 = null;
            }
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5091 == null;
      }
      
      public function saveVolume(param1:Number, param2:Boolean) : void
      {
         _volume = param1;
         switch(_SafeStr_4778)
         {
            case 0:
               _SafeStr_5091.saveVolume(param1,-1,-1,param2);
               break;
            case 1:
               _SafeStr_5091.saveVolume(-1,param1,-1,param2);
               break;
            case 2:
               _SafeStr_5091.saveVolume(-1,-1,param1,param2);
         }
         updateSoundIcons();
      }
      
      private function updateSoundIcons() : void
      {
         if(_volume == 0)
         {
            setBitmapWrapperContent("sounds_on_icon",_SafeStr_5091.soundsOnIconWhite);
            setBitmapWrapperContent("sounds_off_icon",_SafeStr_5091.soundsOffIconColor);
         }
         else
         {
            setBitmapWrapperContent("sounds_on_icon",_SafeStr_5091.soundsOnIconColor);
            setBitmapWrapperContent("sounds_off_icon",_SafeStr_5091.soundsOffIconWhite);
         }
      }
      
      private function onButtonOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "sounds_off_icon":
            case "sounds_off":
               setBitmapWrapperContent("sounds_off_icon",_SafeStr_5091.soundsOffIconColor);
               break;
            case "sounds_on_icon":
            case "sounds_on":
               setBitmapWrapperContent("sounds_on_icon",_SafeStr_5091.soundsOnIconColor);
         }
      }
      
      private function onButtonOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "sounds_off":
               if(_volume != 0)
               {
                  setBitmapWrapperContent("sounds_off_icon",_SafeStr_5091.soundsOffIconWhite);
               }
               break;
            case "sounds_on":
               if(_volume != 1)
               {
                  setBitmapWrapperContent("sounds_on_icon",_SafeStr_5091.soundsOnIconWhite);
               }
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "sounds_off":
               saveVolume(0,false);
               break;
            case "sounds_on":
               saveVolume(1,false);
               break;
            default:
               _SafeCls_51.log("Me Menu Settings, Sound settings item: unknown button: " + _loc3_);
         }
      }
      
      private function setBitmapWrapperContent(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_2133 = _window.findChildByName(param1) as _SafeCls_2133;
         if(_loc3_ != null && param2 != null)
         {
            _loc3_.bitmap = param2.clone();
         }
      }
      
      public function setValue(param1:Number) : void
      {
         _SafeStr_5849.setValue(param1);
         updateSoundIcons();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5091 = "_-V2S"
 * @identifier _SafeStr_5849 = "_-111"
 */
