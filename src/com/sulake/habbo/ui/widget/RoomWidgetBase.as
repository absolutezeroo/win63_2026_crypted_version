package com.sulake.habbo.ui.widget
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class RoomWidgetBase implements IRoomWidget
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4546:EventDispatcherWrapper;
      
      private var _SafeStr_4791:IRoomWidgetMessageListener;
      
      private var _windowManager:_SafeCls_63;
      
      protected var _assets:_SafeCls_76;
      
      protected var _SafeStr_4683:_SafeCls_85;
      
      protected var _SafeStr_4574:IRoomWidgetHandler;
      
      private var _SafeStr_7711:Boolean;
      
      private var _SafeStr_8588:String;
      
      public function RoomWidgetBase(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null, param4:_SafeCls_85 = null)
      {
         super();
         _SafeStr_4574 = param1;
         _windowManager = param2;
         _assets = param3;
         _SafeStr_4683 = param4;
      }
      
      public function get state() : int
      {
         return 0;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function initialize(param1:int = 0) : void
      {
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4791 = null;
         _windowManager = null;
         if(_SafeStr_4546 != null && !_SafeStr_4546.disposed)
         {
            unregisterUpdateEvents(_SafeStr_4546);
         }
         if(_SafeStr_4574)
         {
            _SafeStr_4574.dispose();
            _SafeStr_4574 = null;
         }
         _SafeStr_4546 = null;
         _assets = null;
         _SafeStr_4683 = null;
         _SafeStr_7711 = false;
         _disposed = true;
      }
      
      public function set messageListener(param1:IRoomWidgetMessageListener) : void
      {
         _SafeStr_4791 = param1;
      }
      
      public function get messageListener() : IRoomWidgetMessageListener
      {
         return _SafeStr_4791;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get assets() : _SafeCls_76
      {
         return _assets;
      }
      
      public function get localizations() : _SafeCls_85
      {
         return _SafeStr_4683;
      }
      
      public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 is EventDispatcherWrapper)
         {
            _SafeStr_4546 = param1 as EventDispatcherWrapper;
         }
      }
      
      public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
      }
      
      public function get mainWindow() : _SafeCls_1728
      {
         return null;
      }
      
      public function get widgetHandler() : IRoomWidgetHandler
      {
         return _SafeStr_4574;
      }
      
      public function release() : void
      {
         _SafeStr_4574.container = null;
         _SafeStr_4791 = null;
         if(_SafeStr_4546 != null)
         {
            unregisterUpdateEvents(_SafeStr_4546);
            _SafeStr_4546 = null;
         }
      }
      
      public function reuse(param1:IRoomDesktop) : void
      {
      }
      
      public function set reusable(param1:Boolean) : void
      {
         _SafeStr_7711 = param1;
      }
      
      public function get reusable() : Boolean
      {
         return _SafeStr_7711;
      }
      
      public function set widgetType(param1:String) : void
      {
         _SafeStr_8588 = param1;
      }
      
      public function get widgetType() : String
      {
         return _SafeStr_8588;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4683 = "_-61a"
 * @identifier _SafeStr_4791 = "_-E21"
 * @identifier _SafeStr_7711 = "_-o1n"
 * @identifier _SafeStr_8588 = "_-Q2c"
 */
