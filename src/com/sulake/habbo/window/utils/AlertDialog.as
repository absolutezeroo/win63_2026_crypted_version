package com.sulake.habbo.window.utils
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.INotify;
   import com.sulake.core.window.utils._SafeCls_2674;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class AlertDialog implements _SafeCls_1785, INotify
   {
      
      protected static const LIST_BUTTONS:String = "_alert_button_list";
      
      protected static const _SafeStr_10765:String = "_alert_button_ok";
      
      protected static const _SafeStr_10932:String = "_alert_button_cancel";
      
      protected static const BUTTON_CUSTOM:String = "_alert_button_custom";
      
      protected static const _SafeStr_10556:String = "header_button_close";
      
      protected static const _SafeStr_10581:String = "_alert_text_summary";
      
      private static var _SafeStr_5069:uint = 0;
      
      protected var _SafeStr_5263:String = "";
      
      protected var _SafeStr_7556:String = "";
      
      protected var _disposed:Boolean = false;
      
      protected var _callback:Function = null;
      
      protected var _window:_SafeCls_2110;
      
      protected var _SafeStr_4929:IModalDialog;
      
      public function AlertDialog(param1:_SafeCls_63, param2:XML, param3:String, param4:String, param5:uint, param6:Function, param7:Boolean)
      {
         var _loc8_:_SafeCls_1728 = null;
         super();
         _SafeStr_5069 = _SafeStr_5069 + 1;
         if(param7)
         {
            _SafeStr_4929 = param1.buildModalDialogFromXML(param2);
            _window = _SafeStr_4929.rootWindow as _SafeCls_2110;
         }
         else
         {
            _window = param1.buildFromXML(param2,2) as _SafeCls_2110;
         }
         if(param5 == 0)
         {
            param5 = uint(0x10 | 1 | 2);
         }
         var _loc9_:IItemListWindow = _window.findChildByName("_alert_button_list") as IItemListWindow;
         if(_loc9_)
         {
            if(!(param5 & 0x10))
            {
               _loc8_ = _loc9_.getListItemByName("_alert_button_ok");
               _loc8_.dispose();
            }
            if(!(param5 & 0x20))
            {
               _loc8_ = _loc9_.getListItemByName("_alert_button_cancel");
               _loc8_.dispose();
            }
            if(!(param5 & 0x40))
            {
               _loc8_ = _loc9_.getListItemByName("_alert_button_custom");
               _loc8_.dispose();
            }
         }
         _window.procedure = dialogEventProc;
         _window.center();
         this.title = param3;
         this.summary = param4;
         this.callback = param6;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4929 && !_SafeStr_4929.disposed)
            {
               _SafeStr_4929.dispose();
               _SafeStr_4929 = null;
               _window = null;
            }
            if(_window && !_window.disposed)
            {
               _window.dispose();
               _window = null;
            }
            _callback = null;
            _disposed = true;
         }
      }
      
      protected function dialogEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1884 = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "_alert_button_ok":
                  if(_callback != null)
                  {
                     _loc3_ = _SafeCls_1884.allocate("WE_OK",null,null);
                     _callback(this,_loc3_);
                     _loc3_.recycle();
                     break;
                  }
                  dispose();
                  break;
               case "header_button_close":
               case "_alert_button_cancel":
                  if(_callback != null)
                  {
                     _loc3_ = _SafeCls_1884.allocate("WE_CANCEL",null,null);
                     _callback(this,_loc3_);
                     _loc3_.recycle();
                     break;
                  }
                  dispose();
            }
         }
      }
      
      public function getButtonCaption(param1:int) : _SafeCls_2674
      {
         var _loc2_:IInteractiveWindow = null;
         if(!_disposed)
         {
            switch(param1)
            {
               case 16:
                  _loc2_ = _window.findChildByName("_alert_button_ok") as IInteractiveWindow;
                  break;
               case 32:
                  _loc2_ = _window.findChildByName("_alert_button_cancel") as IInteractiveWindow;
                  break;
               case 64:
                  _loc2_ = _window.findChildByName("_alert_button_custom") as IInteractiveWindow;
            }
         }
         return _loc2_ ? new AlertDialogCaption(_loc2_.caption,_loc2_.toolTipCaption,_loc2_.visible) : null;
      }
      
      public function setButtonCaption(param1:int, param2:_SafeCls_2674) : void
      {
         var _loc3_:IInteractiveWindow = null;
         if(!_disposed)
         {
            switch(param1)
            {
               case 16:
                  _loc3_ = _window.findChildByName("_alert_button_ok") as IInteractiveWindow;
                  break;
               case 32:
                  _loc3_ = _window.findChildByName("_alert_button_cancel") as IInteractiveWindow;
                  break;
               case 64:
                  _loc3_ = _window.findChildByName("_alert_button_custom") as IInteractiveWindow;
            }
         }
         if(_loc3_)
         {
            _loc3_.caption = param2.text;
         }
      }
      
      public function set title(param1:String) : void
      {
         _SafeStr_5263 = param1;
         if(_window)
         {
            _window.caption = _SafeStr_5263;
         }
      }
      
      public function get title() : String
      {
         return _SafeStr_5263;
      }
      
      public function set summary(param1:String) : void
      {
         _SafeStr_7556 = param1;
         if(_window)
         {
            ITextWindow(_window.findChildByTag("DESCRIPTION")).text = _SafeStr_7556;
         }
      }
      
      public function get summary() : String
      {
         return _SafeStr_7556;
      }
      
      public function set titleBarColor(param1:uint) : void
      {
         if(!_window)
         {
            return;
         }
         _window.color = param1;
      }
      
      public function get titleBarColor() : uint
      {
         if(!_window)
         {
            return 0;
         }
         return _window.color;
      }
      
      public function set callback(param1:Function) : void
      {
         _callback = param1;
      }
      
      public function get callback() : Function
      {
         return _callback;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2674 = "_-ar"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5069 = "_-bp"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_7556 = "_-J1b"
 * @identifier _SafeStr_10556 = "_-XX"
 * @identifier _SafeStr_10581 = "_-hP"
 * @identifier _SafeStr_10765 = "_-c17"
 * @identifier _SafeStr_10932 = "_-Y1E"
 */
