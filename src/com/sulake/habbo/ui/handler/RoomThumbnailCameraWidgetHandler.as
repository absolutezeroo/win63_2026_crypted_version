package com.sulake.habbo.ui.handler
{
   import _SafePkg_3032._SafeCls_3031;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_2272;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.widget.camera.RoomThumbnailCameraWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class RoomThumbnailCameraWidgetHandler implements IRoomWidgetHandler, _SafeCls_47
   {
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_5844:RoomDesktop;
      
      private var _SafeStr_4549:RoomThumbnailCameraWidget;
      
      private var _SafeStr_7574:_SafeCls_3031;
      
      public function RoomThumbnailCameraWidgetHandler(param1:RoomDesktop)
      {
         super();
         _SafeStr_5844 = param1;
      }
      
      public function get roomDesktop() : RoomDesktop
      {
         return _SafeStr_5844;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function set widget(param1:RoomThumbnailCameraWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _SafeStr_7574 = new _SafeCls_3031(onThumbnailStatus);
         _container.connection.addMessageEvent(_SafeStr_7574);
      }
      
      public function dispose() : void
      {
         if(_container && _container.connection && _SafeStr_7574)
         {
            _container.connection.removeMessageEvent(_SafeStr_7574);
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
      
      public function get type() : String
      {
         return "RWE_ROOM_THUMBNAIL_CAMERA";
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function collectPhotoData() : _SafeCls_2272
      {
         return _SafeCls_2272(_SafeStr_5844.roomEngine.getRenderRoomMessage(_SafeStr_4549.viewPort,_SafeStr_5844.roomBackgroundColor,true));
      }
      
      public function sendPhotoData(param1:_SafeCls_2272) : void
      {
         _container.connection.send(param1);
      }
      
      private function onThumbnailStatus(param1:_SafeCls_3031) : void
      {
         _SafeStr_4549.destroy();
         if(param1.getParser().isOk())
         {
            _container.windowManager.alert("${navigator.thumbnail.camera.title}","${navigator.thumbnail.camera.success}",16,null);
         }
         else if(param1.getParser().isRenderLimitHit())
         {
            _container.windowManager.alert("${generic.alert.title}","${camera.render.count.info}",0,null);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2272 = "_-3b"
 * @identifier _SafeCls_3031 = "_-V2Z"
 * @identifier _SafePkg_3032 = "_-A1R"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5844 = "_-T1A"
 * @identifier _SafeStr_7574 = "_-CN"
 */
