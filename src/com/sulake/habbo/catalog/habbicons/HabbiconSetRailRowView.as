package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import flash.display.BitmapData;
   
   public class HabbiconSetRailRowView implements _SafeCls_47
   {
      
      private static const BACKGROUND_IDLE:uint = 16313302;
      
      private static const BACKGROUND_HOVER:uint = 16773830;
      
      private static const BACKGROUND_ACTIVE:uint = 15781766;
      
      private static const BORDER_IDLE:uint = 15920341;
      
      private static const BORDER_ACTIVE:uint = 16777215;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4833:HabbiconSetModel;
      
      private var _progressView:HabbiconProgressBarView;
      
      private var _SafeStr_7074:Function;
      
      private var _active:Boolean;
      
      private var _SafeStr_5943:Boolean;
      
      private var _disposed:Boolean;
      
      public function HabbiconSetRailRowView(param1:_SafeCls_1828, param2:Function)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_7074 = param2;
         _progressView = new HabbiconProgressBarView(setRowProgressBar);
         _window.addEventListener("WME_CLICK",onClicked);
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
      }
      
      public function initialize(param1:HabbiconSetModel) : void
      {
         _SafeStr_4833 = param1;
         _window.visible = true;
         setRowTitle.text = param1.title;
         updateIcon();
         refreshProgress(false);
         _active = false;
         _SafeStr_5943 = false;
         updateLook();
      }
      
      public function setActive(param1:Boolean) : void
      {
         _active = param1;
         updateLook();
      }
      
      public function refreshProgress(param1:Boolean) : void
      {
         _progressView.setRatio(_SafeStr_4833.progressRatio,param1);
         setRowProgressText.text = _SafeStr_4833.completed + " / " + _SafeStr_4833.total;
      }
      
      public function update(param1:uint) : void
      {
         _progressView.update(param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window.parent != null)
         {
            (_window.parent as _SafeCls_1828).removeChild(_window);
         }
         _window.removeEventListener("WME_CLICK",onClicked);
         _window.removeEventListener("WME_OVER",onOver);
         _window.removeEventListener("WME_OUT",onOut);
         clearIcon();
         if(_progressView != null)
         {
            _progressView.dispose();
            _progressView = null;
         }
         _window.dispose();
         _window = null;
         _SafeStr_4833 = null;
         _SafeStr_7074 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get _SafeStr_8409() : HabbiconSetModel
      {
         return _SafeStr_4833;
      }
      
      private function updateIcon() : void
      {
         var _loc3_:HabbiconEntryModel = null;
         var _loc1_:BitmapData = null;
         var _loc2_:_SafeCls_2133 = setIcon;
         if(_loc2_ == null)
         {
            return;
         }
         clearIcon();
         if(_SafeStr_4833.habbicons != null && _SafeStr_4833.habbicons.length > 0)
         {
            _loc3_ = _SafeStr_4833.habbicons[0];
            _loc1_ = HabbiconAssetManager.getPreviewBitmap(_loc3_.habbiconId,false);
         }
         if(_loc1_ != null)
         {
            _loc2_.disposesBitmap = true;
            _loc2_.bitmap = _loc1_.clone();
            _loc2_.visible = true;
            _loc2_.invalidate();
         }
         else
         {
            _loc2_.visible = false;
         }
      }
      
      private function clearIcon() : void
      {
         var _loc1_:_SafeCls_2133 = setIcon;
         if(_loc1_ != null && _loc1_.bitmap != null)
         {
            _loc1_.bitmap.dispose();
            _loc1_.bitmap = null;
            _loc1_.invalidate();
         }
      }
      
      private function updateLook() : void
      {
         var _loc1_:uint = _active ? 15781766 : (uint(_SafeStr_5943 ? 16773830 : 16313302));
         var _loc2_:uint = _active || _SafeStr_5943 ? 16777215 : 15920341;
         setRowBackground.color = 0xFF000000 | _loc1_;
         _window.color = 0xFF000000 | _loc2_;
      }
      
      private function onClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7074 != null && _SafeStr_4833 != null)
         {
            _SafeStr_7074(_SafeStr_4833);
         }
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateLook();
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateLook();
      }
      
      private function get setRowTitle() : ITextWindow
      {
         return _window.findChildByName("set_row_title") as ITextWindow;
      }
      
      private function get setRowProgressBar() : _SafeCls_1828
      {
         return _window.findChildByName("set_row_progress_bar") as _SafeCls_1828;
      }
      
      private function get setRowProgressText() : ITextWindow
      {
         return _window.findChildByName("set_row_progress_text") as ITextWindow;
      }
      
      private function get setRowBackground() : _SafeCls_1728
      {
         return _window.findChildByName("set_row_background");
      }
      
      private function get setIcon() : _SafeCls_2133
      {
         return _window.findChildByName("set_icon") as _SafeCls_2133;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4833 = "_-Ep"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_7074 = "_-R25"
 * @identifier _SafeStr_8409 = "set"
 */
