package com.sulake.habbo.ui.handler
{
   import com.sulake.habbo.inventory.events.HabboInventoryEffectsEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.effects.EffectsWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class _SafeCls_3455 implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_4549:EffectsWidget;
      
      public function _SafeCls_3455()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            container = null;
            _SafeStr_4549 = null;
            _disposed = true;
         }
      }
      
      public function get type() : String
      {
         return "RWE_EFFECTS";
      }
      
      public function set widget(param1:EffectsWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         if(_container && _container.inventory)
         {
            _container.inventory.events.removeEventListener("HIEE_EFFECTS_CHANGED",onEffectsChanged);
         }
         _container = param1;
         if(_container && _container.inventory)
         {
            _container.inventory.events.addEventListener("HIEE_EFFECTS_CHANGED",onEffectsChanged);
         }
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      private function onEffectsChanged(param1:HabboInventoryEffectsEvent) : void
      {
         if(_SafeStr_4549)
         {
            _SafeStr_4549.open();
         }
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWRWM_EFFECTS"];
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         if(!param1)
         {
            return null;
         }
         var _loc2_:String = param1.type;
         if("RWRWM_EFFECTS" === _loc2_)
         {
            _SafeStr_4549.open();
         }
         return null;
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3455 = "_-723"
 * @identifier _SafeStr_4549 = "_-1m"
 */
