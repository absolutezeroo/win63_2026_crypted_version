package com.sulake.habbo.ui.widget.roomtools
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.ui.handler.RoomToolsWidgetHandler;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RoomToolsCtrlBase
   {
      
      protected static const DISTANCE_FROM_BOTTOM:int = 55;
      
      protected static const TOOLBAR_X:int = -5;
      
      protected static const _SafeStr_11640:int = 100;
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_4549:RoomToolsWidget;
      
      protected var _windowManager:_SafeCls_63;
      
      protected var _assets:_SafeCls_76;
      
      protected var _SafeStr_4757:Boolean = true;
      
      protected var _SafeStr_5304:Timer;
      
      protected var _SafeStr_6659:Boolean;
      
      protected var _SafeStr_10138:int;
      
      public function RoomToolsCtrlBase(param1:RoomToolsWidget, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super();
         _SafeStr_4549 = param1;
         _windowManager = param2;
         _assets = param3;
         _SafeStr_10138 = handler.container.config.getInteger("room.enter.info.collapse.delay",5000);
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.procedure = null;
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5304)
         {
            _SafeStr_5304.reset();
            _SafeStr_5304 = null;
            _SafeStr_6659 = false;
         }
         _SafeStr_4549 = null;
      }
      
      public function setElementVisible(param1:String, param2:Boolean) : void
      {
         if(!_window || !_window.findChildByName(param1))
         {
            return;
         }
         _window.findChildByName(param1).visible = param2;
      }
      
      protected function collapseAfterDelay() : void
      {
         clearCollapseTimer();
         _SafeStr_5304 = new Timer(_SafeStr_10138,1);
         _SafeStr_5304.addEventListener("timer",collapseTimerEventHandler);
         _SafeStr_5304.start();
      }
      
      protected function collapseIfPending() : void
      {
         if(_SafeStr_6659)
         {
            collapseAfterDelay();
         }
      }
      
      protected function clearCollapseTimer() : void
      {
         if(_SafeStr_5304 != null)
         {
            _SafeStr_5304.reset();
            _SafeStr_5304 = null;
         }
         _SafeStr_6659 = false;
      }
      
      private function collapseTimerEventHandler(param1:TimerEvent) : void
      {
         clearCollapseTimer();
         setCollapsed(true);
      }
      
      protected function cancelWindowCollapse() : void
      {
         if(_SafeStr_5304 != null)
         {
            clearCollapseTimer();
            _SafeStr_6659 = true;
         }
      }
      
      public function setCollapsed(param1:Boolean) : void
      {
      }
      
      public function get isCollapsed() : Boolean
      {
         return _SafeStr_4757;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get handler() : RoomToolsWidgetHandler
      {
         return _SafeStr_4549 ? _SafeStr_4549.handler : null;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _window.visible = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4757 = "_-Oe"
 * @identifier _SafeStr_5304 = "_-z4"
 * @identifier _SafeStr_6659 = "_-ud"
 * @identifier _SafeStr_10138 = "_-Rl"
 * @identifier _SafeStr_11640 = "_-22G"
 */
