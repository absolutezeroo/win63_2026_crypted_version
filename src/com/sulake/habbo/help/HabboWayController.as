package com.sulake.habbo.help
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.habbo.window.widgets._SafeCls_3388;
   
   public class HabboWayController
   {
      
      private const START_PAGE:int = 0;
      
      private var _SafeStr_8500:int = 0;
      
      private var _SafeStr_4846:int = 0;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean = false;
      
      public function HabboWayController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            closeWindow();
            if(_habboHelp)
            {
               _habboHelp = null;
            }
            _disposed = true;
         }
      }
      
      private function get finalPage() : int
      {
         return _habboHelp.getInteger("help.habboway.page.count",6);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showHabboWay() : void
      {
         closeWindow();
         _SafeStr_4929 = _habboHelp.getModalXmlWindow("habbo_way");
         _window = _SafeCls_1828(_SafeStr_4929.rootWindow);
         _window.procedure = onWindowEvent;
         _SafeCls_3388(_SafeCls_2270(_window.findChildByName("page_widget")).widget).size = finalPage;
         setCurrentPage(0);
      }
      
      public function closeWindow() : void
      {
         _window = null;
         if(_SafeStr_4929)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_disposed || !_window || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               closeWindow();
               break;
            case "next_button":
               setCurrentPage(Math.min(finalPage,_SafeStr_4846 + 1));
               _habboHelp.trackGoogle("habboWay","clickNextPage_" + _SafeStr_4846);
               break;
            case "back_button":
            case "previous_button":
               setCurrentPage(Math.max(0,_SafeStr_4846 - 1));
               _habboHelp.trackGoogle("habboWay","clickPrevPage_" + _SafeStr_4846);
               break;
            case "quiz_button":
               _habboHelp.trackGoogle("habboWay","clickQuiz");
               _habboHelp.showHabboWayQuiz();
         }
      }
      
      private function setCurrentPage(param1:int) : void
      {
         _SafeStr_4846 = param1;
         if(_SafeStr_4846 < finalPage)
         {
            if(_SafeStr_4846 == 0)
            {
               _window.findChildByName("previous_button").visible = false;
            }
            else
            {
               _window.findChildByName("previous_button").visible = true;
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("illustration")).assetUri = "${image.library.url}habboway/page_" + _SafeStr_4846 + ".png";
            IStaticBitmapWrapperWindow(_window.findChildByName("dove_image")).assetUri = "help_habboway_dove_off";
            _SafeCls_3388(_SafeCls_2270(_window.findChildByName("page_widget")).widget).position = _SafeStr_4846 + 1;
            _window.findChildByName("correct_title").caption = "${habbo.way.page." + _SafeStr_4846 + ".correct.title}";
            _window.findChildByName("correct_description").caption = "${habbo.way.page." + _SafeStr_4846 + ".correct.description}";
            _window.findChildByName("wrong_title").caption = "${habbo.way.page." + _SafeStr_4846 + ".wrong.title}";
            _window.findChildByName("wrong_description").caption = "${habbo.way.page." + _SafeStr_4846 + ".wrong.description}";
            _window.findChildByName("page_container").visible = true;
            _window.findChildByName("final_page").visible = false;
            _window.findChildByName("page_container").invalidate();
         }
         else
         {
            IStaticBitmapWrapperWindow(_window.findChildByName("illustration")).assetUri = "${image.library.url}habboway/page_end.png";
            IStaticBitmapWrapperWindow(_window.findChildByName("dove_image")).assetUri = "help_habboway_dove_on";
            _SafeCls_3388(_SafeCls_2270(_window.findChildByName("page_widget")).widget).position = 0;
            _window.findChildByName("page_container").visible = false;
            _window.findChildByName("final_page").visible = true;
            _window.findChildByName("final_page").invalidate();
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
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3388 = "_-1I"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_8500 = "_-71m"
 */
