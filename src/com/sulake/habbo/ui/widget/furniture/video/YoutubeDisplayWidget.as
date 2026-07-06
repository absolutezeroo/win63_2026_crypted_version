package com.sulake.habbo.ui.widget.furniture.video
{
   import _SafePkg_2942._SafeCls_2941;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_3849;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class YoutubeDisplayWidget extends RoomWidgetBase
   {
      
      private static const _SafeStr_11099:uint = 4291611903;
      
      private static const _SafeStr_11026:uint = 4294967295;
      
      private var _habboTracking:_SafeCls_72;
      
      private var _SafeStr_4735:Object;
      
      private var _window:_SafeCls_1828;
      
      private var _roomObject:IRoomObject;
      
      private var _SafeStr_4690:_SafeCls_1828;
      
      private var _SafeStr_6180:_SafeCls_1728;
      
      private var _queuedVideoParams:Object;
      
      private var _SafeStr_6604:String;
      
      private var _canControlPlayback:Boolean;
      
      private var _SafeStr_6593:int = -1;
      
      public function YoutubeDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_72)
      {
         super(param1,param2,param3,param4);
         _habboTracking = param5;
         ownHandler.widget = this;
      }
      
      private function get ownHandler() : _SafeCls_3849
      {
         return _SafeStr_4574 as _SafeCls_3849;
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _window;
      }
      
      public function show(param1:IRoomObject, param2:Boolean) : void
      {
         _roomObject = param1;
         _canControlPlayback = param2;
         createWindow(param2);
         _window.visible = true;
      }
      
      private function createWindow(param1:Boolean) : void
      {
         if(_window != null)
         {
            return;
         }
         _window = windowManager.buildFromXML(XML(assets.getAssetByName("video_viewer_xml").content)) as _SafeCls_1828;
         if(param1)
         {
            _SafeStr_6180 = IItemListWindow(_window.findChildByName("playlists")).removeListItemAt(0);
         }
         else
         {
            _window.findChildByName("right_pane").dispose();
            _window.findChildByName("video_background").width = _window.width - 20;
            _window.findChildByName("video_background").setParamFlag(128);
            _window.width -= 250;
         }
         _window.procedure = windowProcedure;
         _window.center();
      }
      
      private function onPlayerLoaderInit(param1:Event) : void
      {
         var _loc2_:Loader = null;
         if(_window == null)
         {
            return;
         }
         var _loc3_:LoaderInfo = param1.target as LoaderInfo;
         if(_loc3_)
         {
            _loc2_ = _loc3_.loader;
            _SafeCls_1729(_window.findChildByName("video_wrapper")).setDisplayObject(_loc2_);
            _loc2_.content.addEventListener("onReady",onPlayerReady);
            _loc2_.content.addEventListener("onStateChange",onPlayerStateChange);
            _loc2_.content.addEventListener("mouseUp",onVideoMouseEvent);
            _loc2_.content.addEventListener("mouseMove",onVideoMouseEvent);
         }
      }
      
      private function onVideoMouseEvent(param1:MouseEvent) : void
      {
         if(_window != null && _canControlPlayback)
         {
            DisplayObject(param1.target).stage.dispatchEvent(new MouseEvent(param1.type));
            if(_SafeStr_4735 && param1.type == "mouseUp" && _SafeStr_6604 != "")
            {
               if(_SafeStr_4735.getPlayerState() == 1)
               {
                  ownHandler.pauseVideo(_roomObject.getId());
               }
               else if(_SafeStr_4735.getPlayerState() == 2)
               {
                  ownHandler.continueVideo(_roomObject.getId());
               }
            }
         }
      }
      
      private function onPlayerReady(param1:Event) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         _SafeStr_4735 = param1.target;
         if(_window != null)
         {
            _loc2_ = _window.findChildByName("video_wrapper");
            _SafeStr_4735.setSize(_loc2_.width,_loc2_.height);
            if(_queuedVideoParams != null)
            {
               loadVideo(_queuedVideoParams);
               _queuedVideoParams = null;
            }
         }
         else
         {
            _SafeStr_4735.destroy();
         }
      }
      
      private function onPlayerStateChange(param1:Event) : void
      {
         _SafeStr_4735 = param1.target;
         if(_window != null)
         {
            switch(_SafeStr_4735.getPlayerState())
            {
               case -1:
               case 1:
                  if(_SafeStr_6593 == 2)
                  {
                     _SafeStr_4735.pauseVideo();
                  }
            }
         }
      }
      
      public function hide(param1:IRoomObject) : void
      {
         if(_roomObject != param1)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6180 != null)
         {
            _SafeStr_6180.dispose();
            _SafeStr_6180 = null;
         }
         if(_SafeStr_4735 != null)
         {
            _SafeStr_4735.destroy();
            _SafeStr_4735 = null;
         }
         if(_SafeStr_6604 != null)
         {
            _habboTracking.trackEventLog("YouTubeTVs",_SafeStr_6604,"video.closed");
         }
         _queuedVideoParams = null;
         _SafeStr_4690 = null;
         _roomObject = null;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide(_roomObject);
         _habboTracking = null;
         super.dispose();
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc5_:_SafeCls_1728 = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:_SafeCls_1728 = null;
         var _loc9_:IItemListWindow = null;
         var _loc7_:int = 0;
         var _loc4_:_SafeCls_1828 = null;
         switch(param1.type)
         {
            case "WME_CLICK":
               switch(param2.name)
               {
                  case "header_button_close":
                     hide(_roomObject);
                     break;
                  case "playlist_prev":
                     ownHandler.switchToPreviousVideo(_roomObject.getId());
                     break;
                  case "playlist_next":
                     ownHandler.switchToNextVideo(_roomObject.getId());
                     break;
                  default:
                     if(param2 is IRegionWindow)
                     {
                        if(_SafeStr_4690 != null)
                        {
                           _SafeStr_4690.findChildByName("item_background").color = 4294967295;
                        }
                        if(_SafeStr_4690 == param2)
                        {
                           _SafeStr_4690 = null;
                           ownHandler.selectPlaylist(_roomObject.getId(),"");
                        }
                        else
                        {
                           _SafeStr_4690 = param2 as _SafeCls_1828;
                           _SafeStr_4690.findChildByName("item_background").color = 4291611903;
                           ownHandler.selectPlaylist(_roomObject.getId(),_SafeStr_4690.name);
                        }
                        updateButtons();
                     }
               }
               break;
            case "WE_RESIZE":
               switch(param2.name)
               {
                  case "video_viewer":
                     if(_window != null)
                     {
                        _loc5_ = _window.findChildByName("right_pane");
                        if(_loc5_ != null)
                        {
                           _loc6_ = _window.width - 29;
                           _loc3_ = _loc6_ * 0.66;
                           _loc8_ = _window.findChildByName("video_background");
                           _loc8_.width = _loc3_;
                           _loc5_.x = _loc8_.right + 9;
                           _loc5_.width = _loc6_ - _loc3_;
                        }
                     }
                     break;
                  case "playlists":
                     _loc9_ = param2 as IItemListWindow;
                     if(_loc9_ != null)
                     {
                        _loc7_ = 0;
                        while(_loc7_ < _loc9_.numListItems)
                        {
                           _loc4_ = _loc9_.getListItemAt(_loc7_) as _SafeCls_1828;
                           _loc4_.findChildByName("item_background").width = _loc9_.width;
                           _loc4_.findChildByName("item_contents").width = _loc9_.width;
                           _loc4_.findChildByName("item_description").width = _loc9_.width - 22;
                           _loc7_++;
                        }
                     }
                     break;
                  case "video_wrapper":
                     if(_SafeStr_4735 != null)
                     {
                        _SafeStr_4735.setSize(param2.width,param2.height);
                     }
               }
         }
      }
      
      public function showVideo(param1:int, param2:String, param3:int, param4:int, param5:int) : void
      {
         if(_roomObject == null || _roomObject.getId() != param1)
         {
            return;
         }
         var _loc6_:Object = param3 > 0 || param4 > 0 ? {
            "videoId":param2,
            "startSeconds":param3,
            "endSeconds":param4,
            "suggestedQuality":"large"
         } : {
            "videoId":param2,
            "suggestedQuality":"large"
         };
         if(_SafeStr_4735 != null)
         {
            loadVideo(_loc6_);
            _queuedVideoParams = null;
         }
         else
         {
            _queuedVideoParams = _loc6_;
         }
         _SafeStr_6593 = param5;
      }
      
      public function controlVideo(param1:int, param2:int) : void
      {
         if(_roomObject == null || _roomObject.getId() != param1)
         {
            return;
         }
         if(_window != null)
         {
            if(_SafeStr_4735)
            {
               switch(param2 - 1)
               {
                  case 0:
                     _SafeStr_6593 = 1;
                     _SafeStr_4735.playVideo();
                     break;
                  case 1:
                     _SafeStr_6593 = 2;
                     _SafeStr_4735.pauseVideo();
               }
            }
         }
      }
      
      private function loadVideo(param1:Object) : void
      {
         _SafeStr_6604 = param1.videoId;
         var _loc2_:Boolean = _SafeStr_6604 != "";
         if(_loc2_)
         {
            _SafeStr_4735.loadVideoById(param1);
            _habboTracking.trackEventLog("YouTubeTVs",_SafeStr_6604,"video.started");
         }
         else
         {
            _SafeStr_4735.stopVideo();
         }
         if(_window != null)
         {
            _window.findChildByName("no_videos_label").visible = !_loc2_;
            _window.findChildByName("video_wrapper").visible = _loc2_;
         }
      }
      
      public function populatePlaylists(param1:int, param2:Vector.<_SafeCls_2941>, param3:String) : void
      {
         var _loc4_:_SafeCls_1828 = null;
         if(_roomObject == null || _roomObject.getId() != param1 || _window == null || _SafeStr_6180 == null)
         {
            return;
         }
         var _loc6_:IItemListWindow = _window.findChildByName("playlists") as IItemListWindow;
         if(_loc6_ == null)
         {
            return;
         }
         _loc6_.destroyListItems();
         _SafeStr_4690 = null;
         for each(var _loc5_ in param2)
         {
            _loc4_ = _SafeStr_6180.clone() as _SafeCls_1828;
            _loc4_.name = _loc5_.playlistId;
            _loc4_.findChildByName("item_background").width = _loc6_.width;
            if(_loc5_.playlistId == param3)
            {
               _loc4_.findChildByName("item_background").color = 4291611903;
               _SafeStr_4690 = _loc4_;
            }
            _loc4_.findChildByName("item_contents").width = _loc6_.width;
            _loc4_.findChildByName("item_title").caption = _loc5_.title;
            _loc4_.findChildByName("item_description").caption = _loc5_.description.replace(/\r/g,"");
            _loc4_.findChildByName("item_description").width = _loc6_.width - 22;
            _loc6_.addListItem(_loc4_);
         }
         updateButtons();
      }
      
      private function updateButtons() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_SafeStr_4690 != null)
         {
            _window.findChildByName("playlist_prev").enable();
            _window.findChildByName("playlist_next").enable();
         }
         else
         {
            _window.findChildByName("playlist_prev").disable();
            _window.findChildByName("playlist_next").disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2941 = "_-y11"
 * @identifier _SafeCls_3849 = "_-t1X"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_4735 = "_-3l"
 * @identifier _SafeStr_6180 = "_-h1C"
 * @identifier _SafeStr_6593 = "_-wP"
 * @identifier _SafeStr_6604 = "_-G1G"
 * @identifier _SafeStr_11026 = "_-gd"
 * @identifier _SafeStr_11099 = "_-pS"
 */
