package com.sulake.habbo.ui.handler
{
   import _SafePkg_2585._SafeCls_2584;
   import _SafePkg_2701._SafeCls_2700;
   import _SafePkg_2701._SafeCls_3759;
   import _SafePkg_2701._SafeCls_3535;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.friendfurni.FriendFurniConfirmWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class _SafeCls_2535 implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_4549:FriendFurniConfirmWidget;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_7280:IMessageEvent = null;
      
      private var _SafeStr_8480:IMessageEvent = null;
      
      private var _SafeStr_8386:IMessageEvent = null;
      
      public function _SafeCls_2535()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function set widget(param1:FriendFurniConfirmWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4568 && _SafeStr_7280)
            {
               _SafeStr_4568.removeMessageEvent(_SafeStr_7280);
               _SafeStr_4568.removeMessageEvent(_SafeStr_8480);
               _SafeStr_4568.removeMessageEvent(_SafeStr_8386);
               _SafeStr_4568 = null;
            }
            _SafeStr_4549 = null;
            _container = null;
            _disposed = true;
         }
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_4568 = param1;
         if(!_SafeStr_7280)
         {
            _SafeStr_7280 = new _SafeCls_3759(onStartConfirmation);
            _SafeStr_8480 = new _SafeCls_3535(onOtherLockConfirmed);
            _SafeStr_8386 = new _SafeCls_2700(onCancelLock);
            _SafeStr_4568.addMessageEvent(_SafeStr_7280);
            _SafeStr_4568.addMessageEvent(_SafeStr_8480);
            _SafeStr_4568.addMessageEvent(_SafeStr_8386);
         }
      }
      
      public function sendLockConfirm(param1:int, param2:Boolean) : void
      {
         _SafeStr_4568.send(new _SafeCls_2584(param1,param2));
      }
      
      private function onStartConfirmation(param1:_SafeCls_3759) : void
      {
         _SafeStr_4549.open(param1.getParser().stuffId,param1.getParser().isOwner);
      }
      
      private function onOtherLockConfirmed(param1:_SafeCls_3535) : void
      {
         _SafeStr_4549.otherConfirmed(param1.getParser().stuffId);
      }
      
      private function onCancelLock(param1:_SafeCls_2700) : void
      {
         _SafeStr_4549.close(param1.getParser().stuffId);
      }
      
      public function get type() : String
      {
         return "";
      }
      
      public function getProcessedEvents() : Array
      {
         return null;
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function getWidgetMessages() : Array
      {
         return [];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2535 = "_-E1P"
 * @identifier _SafeCls_2584 = "_-I14"
 * @identifier _SafeCls_2700 = "_-E24"
 * @identifier _SafeCls_3535 = "_-pZ"
 * @identifier _SafeCls_3759 = "_-J23"
 * @identifier _SafePkg_2585 = "_-D1d"
 * @identifier _SafePkg_2701 = "_-r1e"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_7280 = "_-k1j"
 * @identifier _SafeStr_8386 = "_-X2a"
 * @identifier _SafeStr_8480 = "_-K1K"
 */
