package com.sulake.habbo.navigator.view.search
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class SearchView
   {
      
      private static const INPUT_PLACEHOLDER_TEXTCOLOR:uint = 10461087;
      
      private static const INPUT_TEXTCOLOR:uint = 0;
      
      private static var FILTER_SELECTOR_INDEX_TO_MODE:Array = [5,2,1,3,4];
      
      private static var FILTER_MODE_TO_SELECTOR_INDEX:Array = [0,2,1,3,4,0];
      
      private var _navigator:HabboNewNavigator;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4562:ITextFieldWindow;
      
      private var _SafeStr_6972:_SafeCls_2308;
      
      private var _SafeStr_6535:String;
      
      public function SearchView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_6535 = _navigator.localization.getLocalizationWithParams("navigator.filter.input.placeholder","filter rooms by...");
      }
      
      public function set container(param1:_SafeCls_1828) : void
      {
         _container = param1;
         _SafeStr_6972 = _SafeCls_2308(_container.findChildByName("filter_type_drop_menu"));
         _SafeStr_4562 = ITextFieldWindow(_container.findChildByName("search_input"));
         _SafeStr_4562.addEventListener("WKE_KEY_UP",keyUpHandler);
         _SafeStr_4562.addEventListener("WE_CHANGE",onInputChanged);
         _SafeStr_4562.addEventListener("WE_FOCUSED",onInputFocused);
         var _loc2_:_SafeCls_1728 = _container.findChildByName("clear_search_button");
         if(_loc2_)
         {
            _loc2_.addEventListener("WME_CLICK",onClearSearch);
         }
         clear();
      }
      
      private function onClearSearch(param1:WindowMouseEvent = null) : void
      {
         _SafeStr_4562.focus();
         _SafeStr_4562.caption = "";
         var _loc2_:IStaticBitmapWrapperWindow = _container.findChildByName("search.clear.icon") as IStaticBitmapWrapperWindow;
         _loc2_.assetUri = "common_small_pen";
      }
      
      public function clear() : void
      {
         setInputToFilterPlaceHolder();
         _SafeStr_6972.selection = 0;
         _container.findChildByName("refreshButtonContainer").visible = false;
      }
      
      public function setTextAndSearchModeFromFilter(param1:String, param2:String = "") : void
      {
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc3_:int = _SafeCls_4022.filterInInput(param1);
         if(_loc3_ != 0)
         {
            _SafeStr_6972.selection = FILTER_MODE_TO_SELECTOR_INDEX[_loc3_];
            _SafeStr_4562.caption = param1.substr(_SafeCls_4022.FILTER_PREFIX[_loc3_].length,param1.length - _SafeCls_4022.FILTER_PREFIX[_loc3_].length);
         }
         else
         {
            _SafeStr_4562.caption = param1;
            _SafeStr_6972.selection = 0;
         }
         if(param2 != "" && param2 != _SafeStr_6535)
         {
            _SafeStr_4562.caption = param2;
            setInputFieldTextFormattingToPlaceholder(true);
         }
         else if(_SafeStr_4562.caption == "")
         {
            setInputToFilterPlaceHolder();
         }
         else
         {
            setInputFieldTextFormattingToPlaceholder(false);
         }
         if(_SafeStr_4562.caption.length != 0 && _SafeStr_4562.caption != _SafeStr_6535)
         {
            _container.findChildByName("refreshButtonContainer").visible = true;
            _loc4_ = _container.findChildByName("search.clear.icon") as IStaticBitmapWrapperWindow;
            _loc4_.assetUri = "icons_close";
         }
         else
         {
            _container.findChildByName("refreshButtonContainer").visible = false;
            _loc4_ = _container.findChildByName("search.clear.icon") as IStaticBitmapWrapperWindow;
            _loc4_.assetUri = "common_small_pen";
         }
      }
      
      private function keyUpHandler(param1:WindowKeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            _navigator.performSearch(_navigator.currentResults.searchCodeOriginal,getFilterParameter());
         }
      }
      
      private function getFilterParameter() : String
      {
         return _SafeCls_4022.FILTER_PREFIX[FILTER_SELECTOR_INDEX_TO_MODE[_SafeStr_6972.selection]] + _SafeStr_4562.caption;
      }
      
      private function setInputToFilterPlaceHolder() : void
      {
         setInputFieldTextFormattingToPlaceholder(true);
         _SafeStr_4562.caption = _SafeStr_6535;
      }
      
      private function onInputFocused(param1:_SafeCls_1884) : void
      {
         setInputFieldTextFormattingToPlaceholder(false);
         if(_SafeStr_4562.caption == _SafeStr_6535)
         {
            _SafeStr_4562.caption = "";
         }
      }
      
      private function setInputFieldTextFormattingToPlaceholder(param1:Boolean) : void
      {
         _SafeStr_4562.textColor = param1 ? 10461087 : 0;
         _SafeStr_4562.italic = param1;
      }
      
      private function onInputChanged(param1:_SafeCls_1884) : void
      {
      }
      
      public function get currentInput() : String
      {
         if(_SafeStr_4562 != null)
         {
            return _SafeStr_4562.caption;
         }
         return _SafeStr_6535;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_4022 = "_-q1x"
 * @identifier _SafeStr_4562 = "_-RV"
 * @identifier _SafeStr_6535 = "_-31m"
 * @identifier _SafeStr_6972 = "_-31D"
 */
