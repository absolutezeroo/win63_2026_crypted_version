package com.sulake.habbo.ui.handler
{
   import _SafePkg_2437._SafeCls_3847;
   import _SafePkg_2437._SafeCls_3592;
   import _SafePkg_2437._SafeCls_3290;
   import _SafePkg_2609._SafeCls_3497;
   import _SafePkg_2609._SafeCls_3011;
   import _SafePkg_2609._SafeCls_2883;
   import _SafePkg_2942._SafeCls_4078;
   import _SafePkg_2942._SafeCls_4185;
   import _SafePkg_2942._SafeCls_4338;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.video.YoutubeDisplayWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class _SafeCls_3849 implements IRoomWidgetHandler
   {
      
      private static const CONTROL_COMMAND_PREVIOUS_VIDEO:int = 0;
      
      private static const CONTROL_COMMAND_NEXT_VIDEO:int = 1;
      
      private static const CONTROL_COMMAND_PAUSE_VIDEO:int = 2;
      
      private static const CONTROL_COMMAND_CONTINUE_VIDEO:int = 3;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_4549:YoutubeDisplayWidget;
      
      private var _SafeStr_4546:Vector.<IMessageEvent>;
      
      public function _SafeCls_3849()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_YOUTUBE";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         addMessageEvent(new _SafeCls_3847(onVideo));
         addMessageEvent(new _SafeCls_3592(onPlaylists));
         addMessageEvent(new _SafeCls_3290(onControlVideo));
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(_SafeStr_4546 == null)
         {
            _SafeStr_4546 = new Vector.<IMessageEvent>(0);
         }
         _SafeStr_4546.push(param1);
         _container.connection.addMessageEvent(param1);
      }
      
      private function removeEvents() : void
      {
         for each(var _loc1_ in _SafeStr_4546)
         {
            _container.connection.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
      }
      
      private function onVideo(param1:_SafeCls_3847) : void
      {
         var _loc2_:_SafeCls_4078 = param1.getParser();
         _SafeStr_4549.showVideo(_loc2_.furniId,_loc2_.videoId,_loc2_.startAtSeconds,_loc2_.endAtSeconds,_loc2_.state);
      }
      
      private function onControlVideo(param1:_SafeCls_3290) : void
      {
         var _loc2_:_SafeCls_4338 = param1.getParser();
         _SafeStr_4549.controlVideo(_loc2_.furniId,_loc2_.commandId);
      }
      
      private function onPlaylists(param1:_SafeCls_3592) : void
      {
         var _loc2_:_SafeCls_4185 = param1.getParser();
         _SafeStr_4549.populatePlaylists(_loc2_.furniId,_loc2_.playlists,_loc2_.selectedPlaylistId);
      }
      
      public function set widget(param1:YoutubeDisplayWidget) : void
      {
         _SafeStr_4549 = param1;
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
         var _loc3_:Boolean = false;
         if(_container.roomEngine == null)
         {
            return;
         }
         var _loc4_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc4_.roomId,_loc4_.objectId,_loc4_.category);
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               if(_loc2_ != null)
               {
                  _loc3_ = _container.isOwnerOfFurniture(_loc2_) || _container.sessionDataManager.hasSecurity(4);
                  _SafeStr_4549.show(_loc2_,_loc3_);
                  _container.connection.send(new _SafeCls_2883(_loc2_.getId()));
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _SafeStr_4549.hide(_loc2_);
         }
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         removeEvents();
         _container = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      public function selectPlaylist(param1:int, param2:String) : void
      {
         _container.connection.send(new _SafeCls_3011(param1,param2));
      }
      
      public function switchToPreviousVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_3497(param1,0));
      }
      
      public function switchToNextVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_3497(param1,1));
      }
      
      public function pauseVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_3497(param1,2));
      }
      
      public function continueVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_3497(param1,3));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2883 = "_-Y2s"
 * @identifier _SafeCls_3011 = "_-Gh"
 * @identifier _SafeCls_3290 = "_-sg"
 * @identifier _SafeCls_3497 = "_-Ac"
 * @identifier _SafeCls_3592 = "_-ex"
 * @identifier _SafeCls_3847 = "_-b27"
 * @identifier _SafeCls_3849 = "_-t1X"
 * @identifier _SafeCls_4078 = "_-42w"
 * @identifier _SafeCls_4185 = "_-A1S"
 * @identifier _SafeCls_4338 = "_-S2M"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4549 = "_-1m"
 */
