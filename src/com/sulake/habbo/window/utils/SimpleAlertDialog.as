package com.sulake.habbo.window.utils
{
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class SimpleAlertDialog implements _SafeCls_47
   {
      
      private static const WINDOW_MARGIN:int = 10;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _SafeStr_5520:String;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_6079:IItemListWindow;
      
      private var _SafeStr_6947:IItemListWindow;
      
      private var _SafeStr_7950:_SafeCls_1728;
      
      private var _SafeStr_6344:_SafeCls_1728;
      
      private var _SafeStr_5371:ITextLinkWindow;
      
      private var _SafeStr_5224:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7250:Function;
      
      private var _SafeStr_7497:Function;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      public function SimpleAlertDialog(param1:HabboWindowManagerComponent, param2:String, param3:String, param4:String, param5:String, param6:String, param7:_SafeCls_481, param8:String, param9:Function, param10:Function)
      {
         var _loc12_:String = null;
         super();
         _SafeStr_7250 = param9;
         _SafeStr_7497 = param10;
         _windowManager = param1;
         var _loc14_:_SafeCls_1742 = param1.assets.getAssetByName("simple_alert_xml");
         _SafeStr_4929 = param1.buildModalDialogFromXML(_loc14_.content as XML);
         _window = _SafeCls_1828(_SafeStr_4929.rootWindow);
         _SafeStr_4652 = IItemListWindow(_window.findChildByName("list"));
         _SafeStr_6079 = IItemListWindow(_window.findChildByName("list_top"));
         _SafeStr_6947 = IItemListWindow(_window.findChildByName("list_bottom"));
         _SafeStr_7950 = _window.findChildByName("message");
         _SafeStr_6344 = _window.findChildByName("subtitle");
         _SafeStr_5371 = ITextLinkWindow(_window.findChildByName("link"));
         _SafeStr_5224 = IStaticBitmapWrapperWindow(_window.findChildByName("illustration"));
         _window.findChildByName("header_button_close").dispose();
         _window.procedure = windowProcedure;
         _window.caption = param2;
         _SafeStr_7950.caption = param4;
         if(param7 != null)
         {
            for each(var _loc13_ in [param2,param3,param4,param5])
            {
               if(_loc13_ != null && _loc13_.substr(0,2) == "${" && _loc13_.indexOf("}") > 0)
               {
                  _loc12_ = _loc13_.substring(2,_loc13_.indexOf("}"));
                  for(var _loc11_ in param7)
                  {
                     param1.localization.registerParameter(_loc12_,_loc11_,param7.getValue(_loc11_));
                  }
               }
            }
         }
         if(param3 != null && param3 != "")
         {
            _SafeStr_6344.caption = param3;
         }
         else
         {
            _SafeStr_6344.dispose();
            _SafeStr_6344 = null;
         }
         param6 = param1.interpolate(param6);
         if(param5 != null && param5 != "" && (param6 != null && param6 != "" || param9 != null))
         {
            _SafeStr_5371.caption = param5;
            _SafeStr_5371.addEventListener("WME_CLICK",onSimpleAlertClick);
            _SafeStr_5371.immediateClickMode = true;
            _SafeStr_5520 = param6;
         }
         else
         {
            _SafeStr_5371.dispose();
            _SafeStr_5371 = null;
         }
         if(param8 != null && param8 != "")
         {
            _SafeStr_5224.addEventListener("WE_RESIZED",onIllustrationResized);
            _SafeStr_5224.assetUri = param8;
         }
         else
         {
            _SafeStr_5224.dispose();
            _SafeStr_5224 = null;
         }
         resizeWindow();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            close();
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function close() : void
      {
         if(_SafeStr_7497 != null)
         {
            _SafeStr_7497();
         }
         if(_SafeStr_4929 != null)
         {
            if(_SafeStr_5371 != null)
            {
               _SafeStr_5371.removeEventListener("WME_CLICK",onSimpleAlertClick);
               _SafeStr_5371 = null;
            }
            if(_SafeStr_5224)
            {
               _SafeStr_5224.removeEventListener("WE_RESIZED",onIllustrationResized);
               _SafeStr_5224 = null;
            }
            _window = null;
            _SafeStr_4652 = null;
            _SafeStr_6079 = null;
            _SafeStr_6947 = null;
            _SafeStr_7950 = null;
            _SafeStr_6344 = null;
            _SafeStr_7250 = null;
            _SafeStr_7497 = null;
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK" && param2.name == "close_button")
         {
            dispose();
         }
      }
      
      private function onSimpleAlertClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_5520 != null && _SafeStr_5520.length > 0)
         {
            if(_SafeStr_5520.substr(0,6) == "event:")
            {
               _windowManager.context.createLinkEvent(_SafeStr_5520.substr(6));
               dispose();
            }
            else
            {
               HabboWebTools.openWebPage(_SafeStr_5520,"habboMain");
            }
         }
         else if(_SafeStr_7250 != null)
         {
            _SafeStr_7250();
            dispose();
         }
      }
      
      private function onIllustrationResized(param1:_SafeCls_1884) : void
      {
         _SafeStr_6079.x = _SafeStr_5224.width + 10;
         _SafeStr_6947.width = _SafeStr_6079.right;
         _window.width = _SafeStr_6079.right + 2 * 10;
         _SafeStr_6079.limits.minHeight = _SafeStr_5224.height + 10;
         resizeWindow();
      }
      
      private function resizeWindow() : void
      {
         _SafeStr_6079.arrangeListItems();
         _SafeStr_6947.arrangeListItems();
         _SafeStr_4652.arrangeListItems();
         _window.height = _SafeStr_4652.height + 40;
         _window.center();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5224 = "_-uE"
 * @identifier _SafeStr_5371 = "_-y1z"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_6079 = "_-Z1k"
 * @identifier _SafeStr_6344 = "_-BR"
 * @identifier _SafeStr_6947 = "_-G14"
 * @identifier _SafeStr_7250 = "_-jW"
 * @identifier _SafeStr_7497 = "_-zC"
 * @identifier _SafeStr_7950 = "_-81A"
 */
