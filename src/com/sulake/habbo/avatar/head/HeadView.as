package com.sulake.habbo.avatar.head
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.common._SafeCls_4089;
   
   public class HeadView extends CategoryBaseView implements _SafeCls_4089
   {
      
      public function HeadView(param1:_SafeCls_2660)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_4570.controller.view.getCategoryContainer("head") as _SafeCls_1828;
            _window.visible = false;
            _window.procedure = windowEventProc;
         }
         _SafeStr_4755 = true;
         if(_SafeStr_4570 && _SafeStr_4635 == "")
         {
            _SafeStr_4570.switchCategory("hr");
         }
      }
      
      public function switchCategory(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         inactivateTab(_currentTabName);
         param1 = param1 == "" ? _SafeStr_4635 : param1;
         switch(param1)
         {
            case "hr":
               _currentTabName = "tab_hair";
               break;
            case "ha":
               _currentTabName = "tab_hat";
               break;
            case "he":
               _currentTabName = "tab_accessories";
               break;
            case "ea":
               _currentTabName = "tab_eyewear";
               break;
            case "fa":
               _currentTabName = "tab_masks";
               break;
            default:
               throw new Error("[HeadView] Unknown item category: \"" + param1 + "\"");
         }
         _SafeStr_4635 = param1;
         activateTab(_currentTabName);
         if(!_SafeStr_4755)
         {
            init();
         }
         updateGridView(param1);
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "tab_hair":
                  switchCategory("hr");
                  break;
               case "tab_hat":
                  switchCategory("ha");
                  break;
               case "tab_accessories":
                  switchCategory("he");
                  break;
               case "tab_eyewear":
                  switchCategory("ea");
                  break;
               case "tab_masks":
                  switchCategory("fa");
            }
         }
         else if(param1.type == "WME_OVER")
         {
            switch(param2.name)
            {
               case "tab_hair":
               case "tab_hat":
               case "tab_accessories":
               case "tab_eyewear":
               case "tab_masks":
                  activateTab(param2.name);
            }
         }
         else if(param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "tab_hair":
               case "tab_hat":
               case "tab_accessories":
               case "tab_eyewear":
               case "tab_masks":
                  if(_currentTabName != param2.name)
                  {
                     inactivateTab(param2.name);
                  }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_4089 = "_-a"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4635 = "_-O1R"
 * @identifier _SafeStr_4755 = "_-827"
 */
