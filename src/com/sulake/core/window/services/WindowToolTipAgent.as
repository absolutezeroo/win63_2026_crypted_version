package com.sulake.core.window.services
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IToolTipWindow;
   import flash.display.DisplayObject;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class WindowToolTipAgent extends WindowMouseOperator implements IToolTipAgentService
   {
      
      protected var _SafeStr_5472:String;
      
      protected var _SafeStr_4777:IToolTipWindow;
      
      protected var _SafeStr_5329:Timer;
      
      protected var _SafeStr_7281:Point = new Point(20,20);
      
      protected var _SafeStr_6917:Point = new Point();
      
      protected var _SafeStr_6490:uint = 500;
      
      public function WindowToolTipAgent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function begin(param1:_SafeCls_1728, param2:uint = 0) : _SafeCls_1728
      {
         if(param1 && !param1.disposed)
         {
            if(param1 is IInteractiveWindow)
            {
               _SafeStr_5472 = IInteractiveWindow(param1).toolTipCaption;
               _SafeStr_6490 = IInteractiveWindow(param1).toolTipDelay;
            }
            else
            {
               _SafeStr_5472 = param1.caption;
               _SafeStr_6490 = 500;
            }
            _mouse.x = _SafeStr_4667.mouseX;
            _mouse.y = _SafeStr_4667.mouseY;
            getMousePositionRelativeTo(param1,_mouse,_SafeStr_6917);
            if(_SafeStr_5329 == null)
            {
               _SafeStr_5329 = new Timer(_SafeStr_6490,1);
               _SafeStr_5329.addEventListener("timer",showToolTip);
            }
            _SafeStr_5329.reset();
            _SafeStr_5329.start();
         }
         return super.begin(param1,param2);
      }
      
      override public function end(param1:_SafeCls_1728) : _SafeCls_1728
      {
         if(_SafeStr_5329 != null)
         {
            _SafeStr_5329.stop();
            _SafeStr_5329.removeEventListener("timer",showToolTip);
            _SafeStr_5329 = null;
         }
         hideToolTip();
         return super.end(param1);
      }
      
      override public function operate(param1:int, param2:int) : void
      {
         if(_window && !_window.disposed)
         {
            _mouse.x = param1;
            _mouse.y = param2;
            getMousePositionRelativeTo(_window,_mouse,_SafeStr_6917);
            if(_SafeStr_4777 != null && !_SafeStr_4777.disposed)
            {
               _SafeStr_4777.x = param1 + _SafeStr_7281.x;
               _SafeStr_4777.y = param2 + _SafeStr_7281.y;
            }
         }
      }
      
      protected function showToolTip(param1:TimerEvent) : void
      {
         var _loc2_:Point = null;
         if(_SafeStr_5329 != null)
         {
            _SafeStr_5329.reset();
         }
         if(_window && !_window.disposed)
         {
            if(_window is IInteractiveWindow)
            {
               _SafeStr_5472 = IInteractiveWindow(_window).toolTipCaption;
            }
            else
            {
               _SafeStr_5472 = _window.caption;
            }
            if(_SafeStr_4777 == null || Boolean(_SafeStr_4777.disposed))
            {
               _SafeStr_4777 = _window.context.create(_window.name + "::ToolTip",_SafeStr_5472,8,_window.style,0x20 | 0,null,null,null,0,null,null) as IToolTipWindow;
            }
            _loc2_ = new Point();
            _window.getGlobalPosition(_loc2_);
            _SafeStr_4777.x = _loc2_.x + _SafeStr_6917.x + _SafeStr_7281.x;
            _SafeStr_4777.y = _loc2_.y + _SafeStr_6917.y + _SafeStr_7281.y;
            _SafeStr_4777.visible = _SafeStr_4777.caption.length > 0;
         }
      }
      
      protected function hideToolTip() : void
      {
         if(_SafeStr_4777 != null && !_SafeStr_4777.disposed)
         {
            _SafeStr_4777.destroy();
            _SafeStr_4777 = null;
         }
      }
      
      public function updateCaption(param1:_SafeCls_1728) : void
      {
         var _loc2_:String = null;
         if(param1 == null || Boolean(param1.disposed) || _SafeStr_4777 == null || Boolean(_SafeStr_4777.disposed))
         {
            return;
         }
         if(param1 is IInteractiveWindow)
         {
            _loc2_ = IInteractiveWindow(param1).toolTipCaption;
         }
         else
         {
            _loc2_ = param1.caption;
         }
         if(_loc2_ != _SafeStr_5472)
         {
            _SafeStr_5472 = _loc2_;
            if(_loc2_ == null || _loc2_.length == 0)
            {
               _SafeStr_4777.visible = false;
            }
            else
            {
               _SafeStr_4777.caption = _loc2_;
               _SafeStr_4777.visible = true;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4777 = "_-h1G"
 * @identifier _SafeStr_5329 = "_-G1b"
 * @identifier _SafeStr_5472 = "_-z1C"
 * @identifier _SafeStr_6490 = "_-M2V"
 * @identifier _SafeStr_6917 = "_-EJ"
 * @identifier _SafeStr_7281 = "_-xj"
 */
