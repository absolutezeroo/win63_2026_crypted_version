package com.sulake.habbo.ui.widget.furniture.placeholder
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetShowPlaceholderEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class PlaceholderWidget extends RoomWidgetBase
   {
      
      private var _SafeStr_4550:PlaceholderView;
      
      public function PlaceholderWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null, param4:_SafeCls_85 = null)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWSPE_SHOW_PLACEHOLDER",onShowEvent);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWSPE_SHOW_PLACEHOLDER",onShowEvent);
      }
      
      private function onShowEvent(param1:RoomWidgetShowPlaceholderEvent) : void
      {
         showInterface();
      }
      
      private function showInterface() : void
      {
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = new PlaceholderView(assets,windowManager);
         }
         _SafeStr_4550.showWindow();
      }
      
      private function hideInterface() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeStr_4550 = "_-X1r"
 */
