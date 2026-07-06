package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class DecorateModeView extends AvatarContextInfoButtonView
   {
      
      public function DecorateModeView(param1:AvatarInfoWidget, param2:int, param3:String, param4:int)
      {
         super(param1);
         _SafeStr_4773 = false;
         AvatarContextInfoButtonView.setup(this,param2,param3,param4,1);
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         if(!_window)
         {
            _loc1_ = XmlAsset(_SafeStr_4549.assets.getAssetByName("own_avatar_decorating")).content as XML;
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_,0) as _SafeCls_1828;
            if(!_window)
            {
               return;
            }
            _window.addEventListener("WME_OVER",onMouseHoverEvent);
            _window.addEventListener("WME_OUT",onMouseHoverEvent);
            _SafeStr_4566 = _window.findChildByName("buttons") as IItemListWindow;
            _SafeStr_4566.procedure = eventProc;
            updateButtons();
         }
         activeView = _window;
      }
      
      override public function show() : void
      {
         if(_SafeStr_4651 != null)
         {
            _SafeStr_4651.visible = true;
            _SafeStr_4651.activate();
         }
      }
      
      override public function hide(param1:Boolean) : void
      {
         if(_SafeStr_4651 != null)
         {
            _SafeStr_4651.visible = false;
         }
         _SafeStr_4722 = false;
      }
      
      override protected function set activeView(param1:_SafeCls_1828) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_4651 = param1;
      }
      
      public function isVisible() : Boolean
      {
         return _SafeStr_4651 && _SafeStr_4651.visible;
      }
      
      public function updateButtons() : void
      {
         showButton("decorate");
      }
      
      private function eventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(disposed)
         {
            return;
         }
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               var _loc3_:String = param2.parent.name;
               if("decorate" === _loc3_)
               {
                  widget.isUserDecorating = false;
               }
            }
         }
         else if(param1.type == "WME_OVER")
         {
            super.buttonEventProc(param1,param2);
            _SafeStr_4722 = true;
         }
         else if(param1.type == "WME_OUT")
         {
            super.buttonEventProc(param1,param2);
            _SafeStr_4722 = false;
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
      }
      
      override public function get maximumBlend() : Number
      {
         return 0.8;
      }
      
      private function get widget() : AvatarInfoWidget
      {
         return _SafeStr_4549 as AvatarInfoWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4651 = "_-IY"
 * @identifier _SafeStr_4722 = "_-qg"
 * @identifier _SafeStr_4773 = "_-Qw"
 */
