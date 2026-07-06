package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   
   public class MadMoneyCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _SafeStr_6932:_SafeCls_2013;
      
      public function MadMoneyCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_6932 != null)
         {
            _SafeStr_6932.removeEventListener("WME_CLICK",eventProc);
            _SafeStr_6932 = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_6932 = _window.findChildByName("ctlg_madmoney_button") as _SafeCls_2013;
         if(_SafeStr_6932 != null)
         {
         }
         return true;
      }
      
      private function eventProc(param1:WindowMouseEvent) : void
      {
         var event:WindowMouseEvent = param1;
         page.viewer.catalog.windowManager.alert("TODO","Fix in MadMoneyCatalogWidget.as",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
         {
            param1.dispose();
         });
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_6932 = "_-F2U"
 */
