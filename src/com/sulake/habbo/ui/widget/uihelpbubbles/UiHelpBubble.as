package com.sulake.habbo.ui.widget.uihelpbubbles
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class UiHelpBubble
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4549:UiHelpBubblesWidget;
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_8580:Point;
      
      private var _SafeStr_9917:String;
      
      private var _SafeStr_8061:Boolean;
      
      private var _bubble:_SafeCls_3721;
      
      private var _SafeStr_6684:_SafeCls_2013;
      
      private var _SafeStr_4876:_SafeCls_1828;
      
      private var _SafeStr_10013:Boolean;
      
      private var _SafeStr_7174:_SafeCls_2133;
      
      private var _SafeStr_8239:_SafeCls_1728;
      
      private var _SafeStr_8871:_SafeCls_1728;
      
      private var _SafeStr_5185:Function;
      
      public function UiHelpBubble(param1:UiHelpBubblesWidget, param2:HelpBubbleItem, param3:Boolean)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_4872 = param2.name;
         _SafeStr_9917 = param2.text;
         _SafeStr_8061 = param3;
         _SafeStr_10013 = param2.modal;
         createWindow();
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         if(_SafeStr_8239 != null && _SafeStr_5185 != null)
         {
            _SafeStr_8239.removeEventListener("WME_CLICK",_SafeStr_5185);
         }
         if(_SafeStr_4876)
         {
            _SafeStr_4876.dispose();
            _SafeStr_4876 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function addMouseClickListener(param1:_SafeCls_1728, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.setParamFlag(1,true);
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function createWindow() : void
      {
         var _loc4_:XmlAsset = null;
         var _loc1_:int = 0;
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         if(_SafeStr_10013)
         {
            _loc4_ = _SafeStr_4549.assets.getAssetByName("ui_help_modal") as XmlAsset;
            _SafeStr_4876 = _SafeStr_4549.windowManager.buildFromXML(_loc4_.content as XML,3) as _SafeCls_1828;
         }
         if(_SafeStr_4876)
         {
            _SafeStr_4876.width = _SafeStr_4876.desktop.width;
            _SafeStr_4876.height = _SafeStr_4876.desktop.height;
            _SafeStr_7174 = _SafeStr_4876.findChildByName("bitmap") as _SafeCls_2133;
            addMouseClickListener(_SafeStr_7174,onActivateBubble);
         }
         var _loc2_:XmlAsset = _SafeStr_4549.assets.getAssetByName("ui_help_bubble") as XmlAsset;
         if(!_loc2_)
         {
            return;
         }
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc2_.content as XML,3) as _SafeCls_1828;
         if(!_window)
         {
            return;
         }
         _SafeStr_6684 = _window.findChildByName("help_bubble_btn_ok") as _SafeCls_2013;
         _bubble = _window.findChildByName("bubble") as _SafeCls_3721;
         var _loc3_:ITextWindow = _window.findChildByName("help_bubble_text") as ITextWindow;
         if(_loc3_)
         {
            _loc3_.text = _SafeStr_9917;
            _loc1_ = _loc3_.textHeight;
            _window.height = _loc1_ + 90;
            _SafeStr_6684.y = _loc1_ + 30;
         }
         if(!_SafeStr_8061)
         {
            _SafeStr_6684.caption = _SafeStr_4549.localizations.getLocalization("alert.close.button","alert.close.button");
            addMouseClickListener(_SafeStr_6684,onLastBubble);
         }
         else
         {
            addMouseClickListener(_SafeStr_6684,onNext);
         }
         _window.visible = true;
      }
      
      public function show() : void
      {
         if(_window != null)
         {
            _window.visible = true;
            _window.activate();
         }
      }
      
      private function onActivateBubble(param1:WindowMouseEvent) : void
      {
         _SafeStr_4876.deactivate();
         _window.activate();
      }
      
      private function onNext(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_4549)
         {
            return;
         }
         if(_SafeStr_4876)
         {
            _SafeStr_4876.visible = false;
         }
         _SafeStr_4549.removeHelpBubble(_SafeStr_4872);
      }
      
      private function onLastBubble(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_4549)
         {
            return;
         }
         _SafeStr_4549.sendScriptProceedMessage();
         if(_SafeStr_4876)
         {
            _SafeStr_4876.visible = false;
         }
         _SafeStr_4549.removeHelpBubble(_SafeStr_4872);
      }
      
      public function setModal(param1:Rectangle) : void
      {
         if(!_SafeStr_7174)
         {
            return;
         }
         var _loc3_:BitmapData = new BitmapData(_SafeStr_4876.width,_SafeStr_4876.height,true,4292870144);
         var _loc2_:BitmapData = new BitmapData(param1.width,param1.height,true,16777215);
         _loc3_.copyPixels(_loc2_,_loc2_.rect,new Point(param1.x,param1.y));
         _SafeStr_7174.bitmap = _loc3_;
         _SafeStr_7174.invalidate();
      }
      
      public function setPosition(param1:Point) : void
      {
         _SafeStr_8580 = param1;
         _window.y = _SafeStr_8580.y;
         _window.x = _SafeStr_8580.x - _window.width / 2;
      }
      
      public function setArrowPos(param1:String, param2:int) : void
      {
         _bubble.direction = param1;
         _bubble.pointerOffset = param2 - 8;
      }
      
      public function setCallback(param1:_SafeCls_1728) : void
      {
         if(_SafeStr_5185 != null)
         {
            return;
         }
         _SafeStr_8239 = param1;
         if(!_SafeStr_8061)
         {
            _SafeStr_5185 = onLastBubble;
         }
         else
         {
            _SafeStr_5185 = onNext;
         }
         _SafeStr_8239.addEventListener("WME_CLICK",_SafeStr_5185);
      }
      
      public function setChatFieldCallback(param1:ITextFieldWindow) : void
      {
         if(_SafeStr_5185 != null)
         {
            return;
         }
         _SafeStr_8871 = param1;
         if(!_SafeStr_8061)
         {
            _SafeStr_5185 = onLastBubble;
         }
         else
         {
            _SafeStr_5185 = onNext;
         }
         _SafeStr_8871.addEventListener("WME_CLICK",_SafeStr_5185);
      }
      
      public function getWindow() : _SafeCls_1828
      {
         return _window;
      }
      
      public function getName() : String
      {
         return _SafeStr_4872;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4876 = "_-Py"
 * @identifier _SafeStr_5185 = "_-B1x"
 * @identifier _SafeStr_6684 = "_-2d"
 * @identifier _SafeStr_7174 = "_-Pw"
 * @identifier _SafeStr_8061 = "_-T2O"
 * @identifier _SafeStr_8239 = "_-W2A"
 * @identifier _SafeStr_8580 = "_-h1l"
 * @identifier _SafeStr_8871 = "_-f1X"
 * @identifier _SafeStr_9917 = "_-hN"
 * @identifier _SafeStr_10013 = "_-82N"
 */
