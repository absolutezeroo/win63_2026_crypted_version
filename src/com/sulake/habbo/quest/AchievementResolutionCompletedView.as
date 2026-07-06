package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class AchievementResolutionCompletedView implements _SafeCls_47
   {
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10510:String = "cancel_button";
      
      private var _SafeStr_4593:AchievementsResolutionController;
      
      private var _window:_SafeCls_2110;
      
      private var _badgeCode:String;
      
      private var _stuffCode:String;
      
      public function AchievementResolutionCompletedView(param1:AchievementsResolutionController)
      {
         super();
         _SafeStr_4593 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4593 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4593 != null;
      }
      
      public function get visible() : Boolean
      {
         if(!_window)
         {
            return false;
         }
         return _window.visible;
      }
      
      public function show(param1:String, param2:String) : void
      {
         if(_window == null)
         {
            createWindow();
         }
         initializeWindow();
         _stuffCode = param1;
         _badgeCode = param2;
         setBadge(_badgeCode);
         _window.visible = true;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_2110(_SafeStr_4593.questEngine.getXmlWindow("AchievementResolutionCompleted"));
         addClickListener("header_button_close");
         addClickListener("cancel_button");
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               close();
         }
      }
      
      private function initializeWindow() : void
      {
         _window.center();
      }
      
      private function setBadge(param1:String) : void
      {
         var _loc3_:_SafeCls_2270 = _window.findChildByName("achievement_badge") as _SafeCls_2270;
         var _loc2_:_SafeCls_2654 = _loc3_.widget as _SafeCls_2654;
         IStaticBitmapWrapperWindow(_SafeCls_1828(_loc3_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc2_.badgeId = param1;
         _loc3_.visible = true;
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10510 = "_-t1i"
 */
