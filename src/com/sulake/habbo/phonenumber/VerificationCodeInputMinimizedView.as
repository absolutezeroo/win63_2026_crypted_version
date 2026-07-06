package com.sulake.habbo.phonenumber
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class VerificationCodeInputMinimizedView
   {
      
      private static const BG_COLOR_LIGHT:uint = 4286084205;
      
      private static const BG_COLOR_DARK:uint = 4283781966;
      
      private var _SafeStr_4617:HabboPhoneNumber;
      
      private var _window:_SafeCls_1728;
      
      public function VerificationCodeInputMinimizedView(param1:HabboPhoneNumber)
      {
         super();
         _SafeStr_4617 = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("WME_CLICK",onClicked);
            _window.dispose();
            _window = null;
         }
         _SafeStr_4617 = null;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      private function createWindow() : void
      {
         if(_window)
         {
            return;
         }
         _window = _SafeStr_4617.windowManager.buildFromXML(XML(_SafeStr_4617.assets.getAssetByName("phonenumber_verify_minimized_xml").content));
         _window.addEventListener("WME_CLICK",onClicked);
         _window.addEventListener("WME_OVER",onContainerMouseOver);
         _window.addEventListener("WME_OUT",onContainerMouseOut);
         IRegionWindow(_window).findChildByTag("BGCOLOR").color = 4283781966;
      }
      
      private function onClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4617.setVerifyViewMinimized(false);
      }
      
      private function onContainerMouseOver(param1:WindowMouseEvent) : void
      {
         IRegionWindow(_window).findChildByTag("BGCOLOR").color = 4286084205;
      }
      
      private function onContainerMouseOut(param1:WindowMouseEvent) : void
      {
         IRegionWindow(_window).findChildByTag("BGCOLOR").color = 4283781966;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4617 = "_-Q15"
 */
