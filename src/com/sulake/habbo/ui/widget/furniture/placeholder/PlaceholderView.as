package com.sulake.habbo.ui.widget.furniture.placeholder
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Rectangle;
   
   public class PlaceholderView
   {
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_1828;
      
      public function PlaceholderView(param1:_SafeCls_76, param2:_SafeCls_63)
      {
         super();
         _SafeStr_5517 = param1;
         _windowManager = param2;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function toggleWindow() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            hideWindow();
         }
         else
         {
            showWindow();
         }
      }
      
      public function showWindow() : void
      {
         if(_window == null)
         {
            createWindow();
         }
         if(_window == null)
         {
            return;
         }
         _window.visible = true;
         _window.x = 200;
      }
      
      private function createWindow() : void
      {
         var _loc2_:XmlAsset = _SafeStr_5517.getAssetByName("placeholder") as XmlAsset;
         if(_loc2_ == null || _loc2_.content == null)
         {
            return;
         }
         _window = _windowManager.createWindow("habbohelp_window","",4,0,0x020000 | 1,new Rectangle(-300,300,10,10),null) as _SafeCls_1828;
         _window.buildFromXML(_loc2_.content as XML);
         _window.tags.push("habbo_help_window");
         _window.background = true;
         _window.color = 33554431;
         var _loc1_:_SafeCls_1728 = _window.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.procedure = onWindowClose;
         }
      }
      
      public function hideWindow() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      private function onWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_5517 = "_-A17"
 */
