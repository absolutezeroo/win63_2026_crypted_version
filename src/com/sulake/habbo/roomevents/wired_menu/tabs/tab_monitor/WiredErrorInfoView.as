package com.sulake.habbo.roomevents.wired_menu.tabs.tab_monitor
{
   import _SafePkg_2538._SafeCls_4476;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class WiredErrorInfoView implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4593:WiredMenuController;
      
      private var _windowManager:_SafeCls_63;
      
      public function WiredErrorInfoView(param1:WiredMenuController)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param1.windowManager;
         _window = _windowManager.buildFromXML(XML(param1.assets.getAssetByName("error_info_view_xml").content),1) as _SafeCls_1828;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
      }
      
      public function initialize(param1:_SafeCls_4476) : void
      {
         errorName.text = param1.errorName;
         typeIcon.assetUri = "icon_wired_" + param1.category.toLowerCase() + "_png";
         errorText.text = _SafeStr_4593.localizationManager.getLocalization("wiredmenu.error_info." + param1.errorId);
         _window.height = contentsContainer.height + 48;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         _window.x = Math.max(_window.x,0);
         _window.y = Math.max(_window.y,0);
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         _window.activate();
      }
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         hide();
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_4593 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get errorName() : ITextWindow
      {
         return _window.findChildByName("error_name") as ITextWindow;
      }
      
      private function get errorText() : ITextWindow
      {
         return _window.findChildByName("error_text") as ITextWindow;
      }
      
      private function get contentsContainer() : _SafeCls_1828
      {
         return _window.findChildByName("contents") as _SafeCls_1828;
      }
      
      private function get typeIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("type_icon") as IStaticBitmapWrapperWindow;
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
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4476 = "_-Qa"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4593 = "_-Z2z"
 */
