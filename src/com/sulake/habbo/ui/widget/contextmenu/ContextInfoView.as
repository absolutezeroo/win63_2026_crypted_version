package com.sulake.habbo.ui.widget.contextmenu
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import com.sulake.habbo.utils.FixedSizeStack;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class ContextInfoView implements _SafeCls_47
   {
      
      protected static const CONTEXT_INFO_DELAY:uint = 3000;
      
      protected static const BUTTON_COLOR_DEFAULT:uint = 4281149991;
      
      protected static const BUTTON_COLOR_HOVER:uint = 4282950861;
      
      protected static const _SafeStr_10925:uint = 4288230144;
      
      protected static const LINK_COLOR_ACTIONS_DEFAULT:uint = 16777215;
      
      protected static const LINK_COLOR_ACTIONS_HOVER:uint = 9552639;
      
      protected static const _SafeStr_11162:uint = 16777215;
      
      protected static const _SafeStr_11636:uint = 5789011;
      
      protected static const ICON_COLOR_ENABLED:uint = 13947341;
      
      protected static const ICON_COLOR_DISABLED:uint = 5789011;
      
      private static const _SafeStr_11396:int = 25;
      
      public static const _SafeStr_10349:int = 3;
      
      private static const MAX_VERTICAL_LEAD_RATIO:Number = 0.05;
      
      protected static var _SafeStr_5107:Boolean = false;
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_5308:_SafeCls_1828;
      
      protected var _SafeStr_4651:_SafeCls_1828;
      
      private var _forcedPositionUpdate:Boolean;
      
      protected var _SafeStr_4549:_SafeCls_1870;
      
      protected var _SafeStr_4722:Boolean;
      
      protected var _SafeStr_6573:FixedSizeStack = new FixedSizeStack(25);
      
      protected var _SafeStr_7018:int = -1000000;
      
      protected var _disposed:Boolean = false;
      
      private var _forceActivateOnUpdate:Boolean = true;
      
      protected var _SafeStr_5363:Timer;
      
      protected var _SafeStr_8488:int = 3000;
      
      protected var _SafeStr_7198:Boolean;
      
      protected var _SafeStr_7428:Boolean;
      
      protected var _SafeStr_5600:Number;
      
      protected var _fadeTime:int;
      
      protected var _fadeLength:int = 500;
      
      protected var _SafeStr_4773:Boolean;
      
      public function ContextInfoView(param1:_SafeCls_1870)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_4773 = true;
         _SafeStr_7198 = false;
         _SafeStr_7428 = false;
      }
      
      public static function setupContext(param1:ContextInfoView) : void
      {
         param1._SafeStr_7198 = false;
         param1._fadeLength = 500;
         param1._SafeStr_7428 = false;
         param1._SafeStr_5600 = 1;
         param1._SafeStr_4722 = false;
         if(param1._SafeStr_4773)
         {
            if(!param1._SafeStr_5363)
            {
               param1._SafeStr_5363 = new Timer(param1._SafeStr_8488,1);
               param1._SafeStr_5363.addEventListener("timerComplete",param1.onTimerComplete);
            }
            param1._SafeStr_5363.reset();
            param1._SafeStr_5363.start();
         }
         param1.updateWindow();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get maximumBlend() : Number
      {
         return 1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         _SafeStr_4651 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5308)
         {
            _SafeStr_5308.dispose();
            _SafeStr_5308 = null;
         }
         if(_SafeStr_5363)
         {
            _SafeStr_5363.removeEventListener("timerComplete",onTimerComplete);
            _SafeStr_5363.reset();
            _SafeStr_5363 = null;
         }
         _disposed = true;
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         _SafeStr_7428 = true;
         _fadeTime = 0;
         hide(true);
      }
      
      protected function addMouseClickListener(param1:_SafeCls_1728, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      protected function updateWindow() : void
      {
      }
      
      protected function clickHandler(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetUserActionMessage("RWUAM_START_NAME_CHANGE"));
         _SafeStr_4549.removeView(this,false);
      }
      
      public function setImageAsset(param1:_SafeCls_2133, param2:String, param3:Boolean = false) : void
      {
         var _loc6_:Point = null;
         if(!param1 || !_SafeStr_4549 || !_SafeStr_4549.assets)
         {
            return;
         }
         var _loc5_:BitmapDataAsset = _SafeStr_4549.assets.getAssetByName(param2) as BitmapDataAsset;
         if(!_loc5_)
         {
            return;
         }
         var _loc4_:BitmapData = _loc5_.content as BitmapData;
         if(!_loc4_)
         {
            return;
         }
         if(param1.bitmap)
         {
            param1.bitmap.fillRect(param1.bitmap.rect,0);
         }
         else
         {
            param1.bitmap = new BitmapData(param1.width,param1.height,true,0);
         }
         if(param3)
         {
            _loc6_ = new Point((param1.bitmap.width - _loc4_.width) / 2,(param1.bitmap.height - _loc4_.height) / 2);
         }
         else
         {
            _loc6_ = new Point(0,0);
         }
         param1.bitmap.copyPixels(_loc4_,_loc4_.rect,_loc6_,null,null,true);
         param1.invalidate();
      }
      
      public function show() : void
      {
         if(_SafeStr_4651 != null)
         {
            _SafeStr_4651.visible = true;
            if(!(_SafeStr_4651.parent is _SafeCls_1829))
            {
               _SafeStr_4549.windowManager.getDesktop(0).addChild(_SafeStr_4651);
            }
            if(_forceActivateOnUpdate)
            {
               _SafeStr_4651.activate();
            }
         }
      }
      
      public function hide(param1:Boolean) : void
      {
         if(_SafeStr_4651 != null)
         {
            if(!_SafeStr_7198 && param1 && _SafeStr_5363 != null)
            {
               _SafeStr_7198 = true;
               _SafeStr_5363.start();
            }
            else
            {
               _SafeStr_4651.visible = false;
               _SafeStr_4651.parent = null;
            }
         }
      }
      
      protected function getOffset(param1:Rectangle) : int
      {
         var _loc2_:int = -_SafeStr_4651.height;
         return int(_loc2_ - 4);
      }
      
      protected function getMaximumVerticalLead(param1:Rectangle) : int
      {
         return int(param1.height * 0.05);
      }
      
      public function update(param1:Rectangle, param2:Point, param3:uint) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         if(!param1)
         {
            return;
         }
         if(!_SafeStr_4651)
         {
            updateWindow();
         }
         if(_SafeStr_7428)
         {
            _fadeTime += param3;
            _SafeStr_5600 = (1 - _fadeTime / _fadeLength) * maximumBlend;
         }
         else
         {
            _SafeStr_5600 = maximumBlend;
         }
         if(_SafeStr_5600 <= 0)
         {
            _SafeStr_4549.removeView(this,false);
            return;
         }
         if(!_SafeStr_4722 || _forcedPositionUpdate)
         {
            _loc4_ = getOffset(param1);
            _loc6_ = param2.y - param1.top;
            _SafeStr_6573.addValue(_loc6_);
            _loc7_ = _SafeStr_6573.getMax();
            if(_loc7_ < _SafeStr_7018 - 3)
            {
               _loc7_ = _SafeStr_7018 - 3;
            }
            _loc8_ = param2.y - _loc7_;
            _SafeStr_7018 = _loc7_;
            _loc10_ = param1.top + _loc4_;
            _loc5_ = _loc10_ - getMaximumVerticalLead(param1);
            _loc9_ = _loc8_ + _loc4_;
            if(_loc9_ < _loc5_)
            {
               _loc9_ = _loc5_;
            }
            _SafeStr_4651.x = param2.x - _SafeStr_4651.width / 2;
            _SafeStr_4651.y = _loc9_;
            _forcedPositionUpdate = false;
         }
         _SafeStr_4651.blend = _SafeStr_5600;
         show();
      }
      
      protected function onMouseHoverEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_OVER")
         {
            _SafeStr_4722 = true;
         }
         else if(param1.type == "WME_OUT")
         {
            if(!param1.window.hitTestGlobalPoint(new Point(param1.stageX,param1.stageY)))
            {
               _SafeStr_4722 = false;
            }
         }
      }
      
      protected function setMinimized(param1:Boolean) : void
      {
         _SafeStr_5107 = param1;
         _forcedPositionUpdate = true;
         updateWindow();
      }
      
      protected function getMinimizedView() : _SafeCls_1828
      {
         var _loc1_:XML = null;
         if(!_SafeStr_5308)
         {
            _loc1_ = XmlAsset(_SafeStr_4549.assets.getAssetByName("minimized_menu")).content as XML;
            _SafeStr_5308 = _SafeStr_4549.windowManager.buildFromXML(_loc1_,0) as _SafeCls_1828;
            _SafeStr_5308.findChildByName("minimize").addEventListener("WME_CLICK",onMaximize);
            _SafeStr_5308.findChildByName("minimize").addEventListener("WME_OVER",onMinimizeHover);
            _SafeStr_5308.findChildByName("minimize").addEventListener("WME_OUT",onMinimizeHover);
            _SafeStr_5308.addEventListener("WME_OVER",onMouseHoverEvent);
            _SafeStr_5308.addEventListener("WME_OUT",onMouseHoverEvent);
         }
         return _SafeStr_5308;
      }
      
      private function onMaximize(param1:WindowMouseEvent) : void
      {
         setMinimized(false);
      }
      
      protected function set activeView(param1:_SafeCls_1828) : void
      {
         if(!param1)
         {
            return;
         }
         if(_SafeStr_4651)
         {
            _SafeStr_4651.parent = null;
         }
         _SafeStr_4651 = param1;
      }
      
      protected function onMinimize(param1:WindowMouseEvent) : void
      {
         setMinimized(true);
      }
      
      protected function onMinimizeHover(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1828 = param1.window as _SafeCls_1828;
         if(_loc2_)
         {
            _loc3_ = _loc2_.findChildByName("icon");
            if(_loc3_)
            {
               if(param1.type == "WME_OVER")
               {
                  _loc3_.color = 4282950861;
               }
               else
               {
                  _loc3_.color = 16777215;
               }
            }
         }
      }
      
      public function set forceActivateOnUpdate(param1:Boolean) : void
      {
         _forceActivateOnUpdate = param1;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4651 = "_-IY"
 * @identifier _SafeStr_4722 = "_-qg"
 * @identifier _SafeStr_4773 = "_-Qw"
 * @identifier _SafeStr_5107 = "_-M2e"
 * @identifier _SafeStr_5308 = "_-H2t"
 * @identifier _SafeStr_5363 = "_-G1M"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_6573 = "_-N2z"
 * @identifier _SafeStr_7018 = "_-X2v"
 * @identifier _SafeStr_7198 = "_-K2f"
 * @identifier _SafeStr_7428 = "_-Y1X"
 * @identifier _SafeStr_8488 = "_-QA"
 * @identifier _SafeStr_10349 = "_-V24"
 * @identifier _SafeStr_10925 = "_-Nb"
 * @identifier _SafeStr_11162 = "_-fW"
 * @identifier _SafeStr_11396 = "_-lU"
 * @identifier _SafeStr_11636 = "_-r1G"
 */
