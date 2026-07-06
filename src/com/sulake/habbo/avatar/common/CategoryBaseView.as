package com.sulake.habbo.avatar.common
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   
   public class CategoryBaseView
   {
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_4635:String = "";
      
      protected var _currentTabName:String = "";
      
      protected var _SafeStr_4570:_SafeCls_2660;
      
      protected var _SafeStr_4755:Boolean;
      
      public function CategoryBaseView(param1:_SafeCls_2660)
      {
         super();
         _SafeStr_4570 = param1;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4570 = null;
         _SafeStr_4755 = false;
      }
      
      public function init() : void
      {
      }
      
      public function reset() : void
      {
         _SafeStr_4635 = "";
         _currentTabName = "";
         _SafeStr_4755 = false;
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            init();
         }
         return _window;
      }
      
      public function showPalettes(param1:String, param2:int) : void
      {
         _SafeStr_4570.controller.view.gridView.showPalettes(param2);
      }
      
      protected function updateGridView(param1:String) : void
      {
         _SafeStr_4570.controller.view.gridView.initFromList(_SafeStr_4570,param1);
      }
      
      protected function activateTab(param1:String) : void
      {
         var _loc2_:IStaticBitmapWrapperWindow = null;
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = _window.findChildByName(param1) as _SafeCls_1828;
         if(_loc3_)
         {
            _loc2_ = _loc3_.findChildByTag("BITMAP") as IStaticBitmapWrapperWindow;
            TabUtils.setElementImage(_loc2_,true);
         }
      }
      
      protected function inactivateTab(param1:String) : void
      {
         var _loc2_:IStaticBitmapWrapperWindow = null;
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = _window.findChildByName(param1) as _SafeCls_1828;
         if(_loc3_)
         {
            _loc2_ = _loc3_.findChildByTag("BITMAP") as IStaticBitmapWrapperWindow;
            TabUtils.setElementImage(_loc2_,false);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4635 = "_-O1R"
 * @identifier _SafeStr_4755 = "_-827"
 */
