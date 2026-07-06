package com.sulake.habbo.ui.handler
{
   import _SafePkg_3032._SafeCls_3707;
   import _SafePkg_3032._SafeCls_3233;
   import _SafePkg_3032._SafeCls_3371;
   import _SafePkg_3032._SafeCls_3605;
   import _SafePkg_3032._SafeCls_3602;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_3963;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_3566;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_2050;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_3555;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_3166;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.widget.camera.CameraWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class CameraWidgetHandler implements IRoomWidgetHandler, ILinkEventTracker, _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_6469:_SafeCls_50;
      
      private var _SafeStr_4549:CameraWidget;
      
      private var _SafeStr_7620:_SafeCls_3707;
      
      private var _SafeStr_8337:_SafeCls_3371;
      
      private var _SafeStr_7802:_SafeCls_3233;
      
      private var _SafeStr_8155:_SafeCls_3602;
      
      private var _SafeStr_7568:_SafeCls_3605;
      
      private var _SafeStr_5844:RoomDesktop;
      
      private var _SafeStr_7565:int = 999;
      
      private var _SafeStr_8180:int = 999;
      
      private var _SafeStr_8334:int = 999;
      
      public function CameraWidgetHandler(param1:RoomDesktop)
      {
         super();
         _SafeStr_5844 = param1;
         _SafeStr_7620 = new _SafeCls_3707(onCameraStorageUrlEvent);
         _SafeStr_8337 = new _SafeCls_3371(onPurchaseOK);
         _SafeStr_7802 = new _SafeCls_3233(onPublishStatus);
         _SafeStr_8155 = new _SafeCls_3602(onCompetitionStatus);
         _SafeStr_7568 = new _SafeCls_3605(onInitCameraEvent);
      }
      
      public function get creditPrice() : int
      {
         return _SafeStr_7565;
      }
      
      public function get ducketPrice() : int
      {
         return _SafeStr_8180;
      }
      
      public function get publishDucketPrice() : int
      {
         return _SafeStr_8334;
      }
      
      public function get type() : String
      {
         return "RWE_CAMERA";
      }
      
      public function get roomDesktop() : RoomDesktop
      {
         return _SafeStr_5844;
      }
      
      public function set roomDesktop(param1:RoomDesktop) : void
      {
         _SafeStr_5844 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         if(_container && _container.toolbar)
         {
            _container.toolbar.events.removeEventListener("HTE_ICON_CAMERA",onCameraRequested);
         }
         unregisterLinkEventTracker();
         if(_container && _container.connection)
         {
            _container.connection.removeMessageEvent(_SafeStr_7620);
            _container.connection.removeMessageEvent(_SafeStr_8337);
            _container.connection.removeMessageEvent(_SafeStr_7802);
            _container.connection.removeMessageEvent(_SafeStr_8155);
            _container.connection.removeMessageEvent(_SafeStr_7568);
         }
         _container = param1;
         if(_container && _container.toolbar)
         {
            _container.toolbar.events.addEventListener("HTE_ICON_CAMERA",onCameraRequested);
         }
         registerLinkEventTracker();
         if(_container)
         {
            _container.connection.addMessageEvent(_SafeStr_7620);
            _container.connection.addMessageEvent(_SafeStr_8337);
            _container.connection.addMessageEvent(_SafeStr_7802);
            _container.connection.addMessageEvent(_SafeStr_8155);
            _container.connection.addMessageEvent(_SafeStr_7568);
         }
      }
      
      public function sendInitCameraMessage() : void
      {
         if(_container.sessionDataManager.isPerkAllowed("CAMERA"))
         {
            _container.connection.send(new _SafeCls_3555());
         }
      }
      
      private function onInitCameraEvent(param1:_SafeCls_3605) : void
      {
         _SafeStr_7565 = param1.getParser().getCreditPrice();
         _SafeStr_8180 = param1.getParser().getDucketPrice();
         _SafeStr_8334 = param1.getParser().getPublishDucketPrice();
      }
      
      private function onPurchaseOK(param1:_SafeCls_3371) : void
      {
         if(_SafeStr_4549)
         {
            _SafeStr_4549.purchaseSuccessful();
         }
      }
      
      private function onPublishStatus(param1:_SafeCls_3233) : void
      {
         if(_SafeStr_4549)
         {
            _SafeStr_4549.publishingStatus(param1);
         }
      }
      
      private function onCompetitionStatus(param1:_SafeCls_3602) : void
      {
         if(_SafeStr_4549)
         {
            _SafeStr_4549.competitionStatus(param1);
         }
      }
      
      private function onCameraStorageUrlEvent(param1:_SafeCls_3707) : void
      {
         if(!_SafeStr_4549)
         {
            return;
         }
         var _loc2_:String = param1.getParser().url;
         _SafeStr_4549.setRenderedPhotoUrl(_loc2_);
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(_container && container.connection)
         {
            _container.connection.removeMessageEvent(_SafeStr_7620);
            _container.connection.removeMessageEvent(_SafeStr_8337);
            _container.connection.removeMessageEvent(_SafeStr_7802);
            _container.connection.removeMessageEvent(_SafeStr_8155);
            _container.connection.removeMessageEvent(_SafeStr_7568);
         }
         if(_container && _container.toolbar)
         {
            _container.toolbar.events.removeEventListener("HTE_ICON_CAMERA",onCameraRequested);
         }
         unregisterLinkEventTracker();
         _disposed = true;
         _container = null;
         _SafeStr_5844 = null;
         _SafeStr_4549 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set widget(param1:CameraWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function get linkPattern() : String
      {
         return "camera/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            openCamera("chatCameraCommand");
         }
      }
      
      private function registerLinkEventTracker() : void
      {
         if(_container == null || _container.windowManager == null)
         {
            return;
         }
         _SafeStr_6469 = _container.windowManager as _SafeCls_50;
         if(_SafeStr_6469 != null)
         {
            _SafeStr_6469.context.addLinkEventTracker(this);
         }
      }
      
      private function unregisterLinkEventTracker() : void
      {
         if(_SafeStr_6469 == null)
         {
            return;
         }
         _SafeStr_6469.context.removeLinkEventTracker(this);
         _SafeStr_6469 = null;
      }
      
      private function openCamera(param1:String) : void
      {
         if(_container == null || _container.toolbar == null || !_container.sessionDataManager.isPerkAllowed("CAMERA"))
         {
            return;
         }
         var _loc2_:HabboToolbarEvent = new HabboToolbarEvent("HTE_ICON_CAMERA");
         _loc2_.iconName = param1;
         _container.toolbar.events.dispatchEvent(_loc2_);
      }
      
      private function onCameraRequested(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_ICON_CAMERA")
         {
            if(_SafeStr_4549)
            {
               _SafeStr_4549.startTakingPhoto(param1.iconName);
            }
         }
      }
      
      public function confirmPhotoPurchase() : void
      {
         _container.connection.send(new _SafeCls_3166());
      }
      
      public function confirmPhotoPublish() : void
      {
         _container.connection.send(new _SafeCls_3566());
      }
      
      public function confirmPhotoCompetitionSubmit() : void
      {
         _container.connection.send(new _SafeCls_3963());
      }
      
      public function collectPhotoData() : _SafeCls_2050
      {
         if(_SafeStr_5844 == null)
         {
            return null;
         }
         return _SafeStr_5844.roomEngine.getRenderRoomMessage(_SafeStr_4549.getViewPort(),_SafeStr_5844.roomBackgroundColor) as _SafeCls_2050;
      }
      
      public function sendPhotoData(param1:_SafeCls_2050) : void
      {
         _container.connection.send(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_2050 = "_-O2I"
 * @identifier _SafeCls_3166 = "_-m1J"
 * @identifier _SafeCls_3233 = "_-8D"
 * @identifier _SafeCls_3371 = "_-D1O"
 * @identifier _SafeCls_3555 = "_-b1t"
 * @identifier _SafeCls_3566 = "_-92M"
 * @identifier _SafeCls_3602 = "_-U2L"
 * @identifier _SafeCls_3605 = "_-S2F"
 * @identifier _SafeCls_3707 = "_-6v"
 * @identifier _SafeCls_3963 = "_-820"
 * @identifier _SafePkg_3032 = "_-A1R"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5844 = "_-T1A"
 * @identifier _SafeStr_6469 = "_-C0"
 * @identifier _SafeStr_7565 = "_-C29"
 * @identifier _SafeStr_7568 = "_-bV"
 * @identifier _SafeStr_7620 = "_-sh"
 * @identifier _SafeStr_7802 = "_-Fu"
 * @identifier _SafeStr_8155 = "_-72K"
 * @identifier _SafeStr_8180 = "_-C22"
 * @identifier _SafeStr_8334 = "_-Kb"
 * @identifier _SafeStr_8337 = "_-Q1z"
 */
