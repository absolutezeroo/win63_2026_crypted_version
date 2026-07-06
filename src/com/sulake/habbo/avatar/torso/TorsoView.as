package com.sulake.habbo.avatar.torso
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_4089;
   
   public class TorsoView extends CategoryBaseView implements _SafeCls_4089
   {
      
      public function TorsoView(param1:TorsoModel)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_4570.controller.view.getCategoryContainer("torso") as _SafeCls_1828;
            _window.visible = false;
            _window.procedure = windowEventProc;
         }
         _SafeStr_4755 = true;
         if(_SafeStr_4570 && _SafeStr_4635 == "")
         {
            _SafeStr_4570.switchCategory("ch");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_4570 = null;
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
            case "ch":
               _currentTabName = "tab_shirt";
               break;
            case "cc":
               _currentTabName = "tab_jacket";
               break;
            case "cp":
               _currentTabName = "tab_prints";
               break;
            case "ca":
               _currentTabName = "tab_accessories";
               break;
            default:
               throw new Error("[TorsoView] Unknown item category: \"" + param1 + "\"");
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
               case "tab_jacket":
                  switchCategory("cc");
                  break;
               case "tab_shirt":
                  switchCategory("ch");
                  break;
               case "tab_accessories":
                  switchCategory("ca");
                  break;
               case "tab_prints":
                  switchCategory("cp");
            }
         }
         else if(param1.type == "WME_OVER")
         {
            switch(param2.name)
            {
               case "tab_jacket":
               case "tab_prints":
               case "tab_shirt":
               case "tab_accessories":
                  activateTab(param2.name);
            }
         }
         else if(param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "tab_jacket":
               case "tab_prints":
               case "tab_shirt":
               case "tab_accessories":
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
 * @identifier _SafeCls_4089 = "_-a"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4635 = "_-O1R"
 * @identifier _SafeStr_4755 = "_-827"
 */
