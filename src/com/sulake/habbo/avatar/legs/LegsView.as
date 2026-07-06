package com.sulake.habbo.avatar.legs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.common._SafeCls_4089;
   
   public class LegsView extends CategoryBaseView implements _SafeCls_4089
   {
      
      public function LegsView(param1:_SafeCls_2660)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_4570.controller.view.getCategoryContainer("legs") as _SafeCls_1828;
            _window.visible = false;
            _window.procedure = windowEventProc;
         }
         _SafeStr_4755 = true;
         if(_SafeStr_4570 && _SafeStr_4635 == "")
         {
            _SafeStr_4570.switchCategory("lg");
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
         param1 = param1 == "" ? _SafeStr_4635 : param1;
         inactivateTab(_currentTabName);
         switch(param1)
         {
            case "lg":
               _currentTabName = "tab_pants";
               break;
            case "sh":
               _currentTabName = "tab_shoes";
               break;
            case "wa":
               _currentTabName = "tab_belts";
               break;
            default:
               throw new Error("[LegsView] Unknown item category: \"" + param1 + "\"");
         }
         _SafeStr_4635 = param1;
         activateTab(_currentTabName);
         if(!_SafeStr_4755)
         {
            init();
         }
         updateGridView(_SafeStr_4635);
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "tab_pants":
                  switchCategory("lg");
                  break;
               case "tab_shoes":
                  switchCategory("sh");
                  break;
               case "tab_belts":
                  switchCategory("wa");
            }
         }
         else if(param1.type == "WME_OVER")
         {
            switch(param2.name)
            {
               case "tab_pants":
               case "tab_shoes":
               case "tab_belts":
                  activateTab(param2.name);
            }
         }
         else if(param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "tab_pants":
               case "tab_shoes":
               case "tab_belts":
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
