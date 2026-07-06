package com.sulake.habbo.messenger.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class MessengerHabbiconPickerTileView implements _SafeCls_47
   {
      
      private static const SLOT_FILLED_COLOR:uint = 4294967295;
      
      private static const SLOT_EMPTY_COLOR:uint = 4292730333;
      
      private static const SLOT_FILLED_HOVER_COLOR:uint = 4293848814;
      
      private var _window:_SafeCls_1828;
      
      private var _entry:MessengerHabbiconPickerEntry;
      
      private var _SafeStr_7074:Function;
      
      private var _SafeStr_5662:Function;
      
      private var _SafeStr_5196:_SafeCls_1828;
      
      private var _SafeStr_6410:Boolean;
      
      private var _disposed:Boolean;
      
      public function MessengerHabbiconPickerTileView(param1:_SafeCls_1828, param2:MessengerHabbiconPickerEntry, param3:Function, param4:_SafeCls_63, param5:Function, param6:Function)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _entry = param2;
         _SafeStr_7074 = param3;
         _SafeStr_5662 = param6;
         addWheelListener(_window);
         addWheelListener(background);
         addWheelListener(bitmap);
         var _loc7_:Boolean = param2 != null;
         background.color = _loc7_ ? 4294967295 : 4292730333;
         background.blend = _loc7_ ? 0.85 : 0.4;
         _window.mouseThreshold = _loc7_ ? 0 : 10;
         IRegionWindow(_window).toolTipCaption = _loc7_ ? param2.name : "";
         if(param2 == null)
         {
            bitmap.visible = false;
            return;
         }
         if(_loc7_)
         {
            _window.addEventListener("WME_CLICK",onClicked);
            _window.addEventListener("WME_OVER",onHovered);
            _window.addEventListener("WME_OUT",onOut);
         }
         refreshBitmap();
         addUnseenCounter(param4,param5);
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function clearUnseenCounterForHabbicon(param1:int) : void
      {
         if(_entry != null && _entry.habbiconId == param1)
         {
            removeUnseenCounter();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6410)
         {
            HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onAssetsLoaded);
            _SafeStr_6410 = false;
         }
         if(_window != null)
         {
            if(_window.parent != null)
            {
               _SafeCls_1828(_window.parent).removeChild(_window);
            }
            removeWheelListener(_window);
            removeWheelListener(background);
            removeWheelListener(bitmap);
            _window.removeEventListener("WME_CLICK",onClicked);
            _window.removeEventListener("WME_OVER",onHovered);
            _window.removeEventListener("WME_OUT",onOut);
            removeUnseenCounter();
            clearBitmap();
            _window.dispose();
            _window = null;
         }
         _entry = null;
         _SafeStr_7074 = null;
         _SafeStr_5662 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function refreshBitmap() : void
      {
         var _loc1_:BitmapData = null;
         clearBitmap();
         _loc1_ = HabbiconAssetManager.getPreviewBitmap(_entry.habbiconId,false);
         if(_loc1_ == null)
         {
            bitmap.bitmap = new BitmapData(40,40,true,0);
            bitmap.visible = true;
            bitmap.invalidate();
            if(!_SafeStr_6410)
            {
               HabbiconAssetManager.addEventListener("habbicon_assets_loaded",onAssetsLoaded);
               _SafeStr_6410 = true;
            }
            return;
         }
         bitmap.bitmap = _loc1_.clone();
         bitmap.visible = true;
         bitmap.invalidate();
      }
      
      private function addUnseenCounter(param1:_SafeCls_63, param2:Function) : void
      {
         var _loc3_:ITextWindow = null;
         if(param1 == null || param2 == null || !param2(_entry.habbiconId))
         {
            return;
         }
         _SafeStr_5196 = param1.createUnseenItemCounter();
         _loc3_ = _SafeStr_5196.findChildByName("count") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = "1";
         }
         _SafeStr_5196.x = _window.width - _SafeStr_5196.width - 1;
         _SafeStr_5196.y = 1;
         _window.addChild(_SafeStr_5196);
      }
      
      private function removeUnseenCounter() : void
      {
         if(_SafeStr_5196 == null)
         {
            return;
         }
         if(_SafeStr_5196.parent != null)
         {
            _SafeCls_1828(_SafeStr_5196.parent).removeChild(_SafeStr_5196);
         }
         _SafeStr_5196.dispose();
         _SafeStr_5196 = null;
      }
      
      private function onAssetsLoaded(param1:Event) : void
      {
         HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onAssetsLoaded);
         _SafeStr_6410 = false;
         if(!_disposed)
         {
            refreshBitmap();
         }
      }
      
      private function onClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7074 != null)
         {
            _SafeStr_7074(_entry.habbiconId,param1.shiftKey);
         }
      }
      
      private function onHovered(param1:WindowMouseEvent) : void
      {
         background.color = 4293848814;
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         background.color = 4294967295;
      }
      
      private function addWheelListener(param1:_SafeCls_1728) : void
      {
         if(param1 == null || _SafeStr_5662 == null)
         {
            return;
         }
         param1.addEventListener("WME_WHEEL",_SafeStr_5662);
         param1.addEventListener("WME_WHEEL_HORIZONTAL",_SafeStr_5662);
      }
      
      private function removeWheelListener(param1:_SafeCls_1728) : void
      {
         if(param1 == null || _SafeStr_5662 == null)
         {
            return;
         }
         param1.removeEventListener("WME_WHEEL",_SafeStr_5662);
         param1.removeEventListener("WME_WHEEL_HORIZONTAL",_SafeStr_5662);
      }
      
      private function clearBitmap() : void
      {
         if(bitmap != null && bitmap.bitmap != null)
         {
            bitmap.bitmap.dispose();
            bitmap.bitmap = null;
         }
      }
      
      private function get bitmap() : _SafeCls_2133
      {
         return _window.findChildByName("habbicon_icon") as _SafeCls_2133;
      }
      
      private function get background() : _SafeCls_2254
      {
         return _window.findChildByName("habbicon_item_bg") as _SafeCls_2254;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_5196 = "_-Wd"
 * @identifier _SafeStr_5662 = "_-SD"
 * @identifier _SafeStr_6410 = "_-kl"
 * @identifier _SafeStr_7074 = "_-R25"
 */
