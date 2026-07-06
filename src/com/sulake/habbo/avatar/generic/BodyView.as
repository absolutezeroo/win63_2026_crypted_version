package com.sulake.habbo.avatar.generic
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.common._SafeCls_4089;
   
   public class BodyView extends CategoryBaseView implements _SafeCls_4089
   {
      
      private const TAB_BOY_ID:String = "tab_boy";
      
      private const TAB_GIRL_ID:String = "tab_girl";
      
      public function BodyView(param1:_SafeCls_2660)
      {
         super(param1);
         _SafeStr_4635 = "hd";
      }
      
      override public function reset() : void
      {
         super.reset();
         _SafeStr_4635 = "hd";
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_4570.controller.view.getCategoryContainer("generic") as _SafeCls_1828;
            _window.visible = false;
            _window.procedure = windowEventProc;
         }
         updateGridView("hd");
         _SafeStr_4755 = true;
         updateGenderTab();
      }
      
      override public function getWindowContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            init();
         }
         updateGenderTab();
         return _window;
      }
      
      public function updateGenderTab() : void
      {
         if(_SafeStr_4570 == null)
         {
            return;
         }
         switch(_SafeStr_4570.controller.gender)
         {
            case "M":
               activateTab("tab_boy");
               inactivateTab("tab_girl");
               break;
            case "F":
               activateTab("tab_girl");
               inactivateTab("tab_boy");
         }
      }
      
      public function switchCategory(param1:String) : void
      {
         updateGenderTab();
         updateGridView(param1 == "" ? _SafeStr_4635 : param1);
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "tab_boy":
                  _SafeStr_4570.controller.gender = "M";
                  param1.stopPropagation();
                  break;
               case "tab_girl":
                  _SafeStr_4570.controller.gender = "F";
                  param1.stopPropagation();
            }
         }
         else if(param1.type == "WME_OVER")
         {
            switch(param2.name)
            {
               case "tab_boy":
               case "tab_girl":
                  activateTab(param2.name);
            }
         }
         else if(param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "tab_boy":
               case "tab_girl":
                  updateGenderTab();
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
