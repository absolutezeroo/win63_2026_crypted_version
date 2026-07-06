package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_2082;
   import com.sulake.habbo.sound._SafeCls_2657;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPlayListEditorNowPlayingEvent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class MainWindowHandler
   {
      
      private static const SHOW_BUY_MORE_MUSIC_DISK_COUNT:int = 6;
      
      private static const MY_MUSIC_SHOW_SCROLLBAR_ITEM_COUNT_LIMIT:int = 9;
      
      private static const PLAYLIST_SHOW_SCROLLBAR_ITEM_COUNT_LIMIT:int = 5;
      
      private var _SafeStr_4549:PlayListEditorWidget;
      
      private var _SafeStr_5008:_SafeCls_2082;
      
      private var _SafeStr_4565:_SafeCls_1828;
      
      private var _SafeStr_6786:_SafeCls_2254;
      
      private var _SafeStr_6862:_SafeCls_2254;
      
      private var _SafeStr_5586:MusicInventoryGridView;
      
      private var _SafeStr_5987:PlayListEditorItemListView;
      
      private var _SafeStr_4990:MusicInventoryStatusView;
      
      private var _SafeStr_5162:PlayListStatusView;
      
      private var _SafeStr_8757:IScrollbarWindow;
      
      private var _SafeStr_8504:IScrollbarWindow;
      
      public function MainWindowHandler(param1:PlayListEditorWidget, param2:_SafeCls_2082)
      {
         var _loc3_:BitmapData = null;
         super();
         _SafeStr_4549 = param1;
         _SafeStr_5008 = param2;
         var _loc5_:Array = ["title_mymusic","title_playlist","background_preview_playing","background_get_more_music","background_add_songs"];
         for each(var _loc4_ in _loc5_)
         {
            _loc3_ = _SafeStr_4549.getImageGalleryAssetBitmap(_loc4_);
            if(_loc3_ != null)
            {
               _loc3_.dispose();
            }
            else
            {
               _SafeStr_4549.retrieveWidgetImage(_loc4_);
            }
         }
         createWindow();
         _SafeStr_5586 = new MusicInventoryGridView(param1,getMusicInventoryGrid(),param2);
         _SafeStr_5987 = new PlayListEditorItemListView(param1,getPlayListEditorItemList());
         _SafeStr_4990 = new MusicInventoryStatusView(param1,getMusicInventoryStatusContainer());
         _SafeStr_5162 = new PlayListStatusView(param1,getPlayListStatusContainer());
         refreshLoadableAsset();
      }
      
      public function get window() : _SafeCls_1728
      {
         return _SafeStr_4565;
      }
      
      public function get musicInventoryView() : MusicInventoryGridView
      {
         return _SafeStr_5586;
      }
      
      public function get playListEditorView() : PlayListEditorItemListView
      {
         return _SafeStr_5987;
      }
      
      public function destroy() : void
      {
         if(_SafeStr_5008)
         {
            _SafeStr_5008.stop(2);
            _SafeStr_5008 = null;
         }
         if(_SafeStr_5586)
         {
            _SafeStr_5586.destroy();
            _SafeStr_5586 = null;
         }
         if(_SafeStr_5987)
         {
            _SafeStr_5987.destroy();
            _SafeStr_5987 = null;
         }
         if(_SafeStr_5162)
         {
            _SafeStr_5162.destroy();
            _SafeStr_5162 = null;
         }
         if(_SafeStr_4990)
         {
            _SafeStr_4990.destroy();
            _SafeStr_4990 = null;
         }
         _SafeStr_4565.destroy();
         _SafeStr_4565 = null;
      }
      
      public function hide() : void
      {
         _SafeStr_4565.visible = false;
         if(_SafeStr_4549 != null)
         {
            _SafeStr_4549.stopUserSong();
         }
      }
      
      public function show() : void
      {
         _SafeStr_5008.requestUserSongDisks();
         var _loc1_:_SafeCls_2657 = _SafeStr_5008.getRoomItemPlaylist();
         if(_loc1_ != null)
         {
            _loc1_.requestPlayList();
            selectPlayListStatusViewByFurniPlayListState();
         }
         _SafeStr_4565.visible = true;
      }
      
      public function refreshLoadableAsset(param1:String = "") : void
      {
         if(param1 == "" || param1 == "title_mymusic")
         {
            assignWindowBitmapByAsset(_SafeStr_6786,"music_inventory_splash_image","title_mymusic");
         }
         if(param1 == "" || param1 == "title_playlist")
         {
            assignWindowBitmapByAsset(_SafeStr_6862,"playlist_editor_splash_image","title_playlist");
         }
         if(param1 == "" || param1 == "background_preview_playing")
         {
            _SafeStr_4990.setPreviewPlayingBackgroundImage(_SafeStr_4549.getImageGalleryAssetBitmap("background_preview_playing"));
         }
         if(param1 == "" || param1 == "background_get_more_music")
         {
            _SafeStr_4990.setGetMoreMusicBackgroundImage(_SafeStr_4549.getImageGalleryAssetBitmap("background_get_more_music"));
         }
         if(param1 == "" || param1 == "background_add_songs")
         {
            _SafeStr_5162.addSongsBackgroundImage = _SafeStr_4549.getImageGalleryAssetBitmap("background_add_songs");
         }
      }
      
      private function assignWindowBitmapByAsset(param1:_SafeCls_1828, param2:String, param3:String) : void
      {
         var _loc4_:BitmapData = null;
         var _loc5_:_SafeCls_2133 = param1.getChildByName(param2) as _SafeCls_2133;
         if(_loc5_ != null)
         {
            _loc4_ = _SafeStr_4549.getImageGalleryAssetBitmap(param3);
            if(_loc4_ != null)
            {
               _loc5_.bitmap = _loc4_;
               _loc5_.width = _loc4_.width;
               _loc5_.height = _loc4_.height;
            }
         }
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_4549 == null)
         {
            return;
         }
         var _loc2_:XmlAsset = _SafeStr_4549.assets.getAssetByName("playlisteditor_main_window") as XmlAsset;
         _SafeStr_4565 = _SafeStr_4549.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
         if(_SafeStr_4565 == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4565.position = new Point(80,0);
         var _loc3_:_SafeCls_1828 = _SafeStr_4565.getChildByName("content_area") as _SafeCls_1828;
         if(_loc3_ == null)
         {
            throw new Error("Window is missing \'content_area\' element");
         }
         _SafeStr_6786 = _loc3_.getChildByName("my_music_border") as _SafeCls_2254;
         _SafeStr_6862 = _loc3_.getChildByName("playlist_border") as _SafeCls_2254;
         if(_SafeStr_6786 == null)
         {
            throw new Error("Window content area is missing \'my_music_border\' window element");
         }
         if(_SafeStr_6862 == null)
         {
            throw new Error("Window content area is missing \'playlist_border\' window element");
         }
         _SafeStr_8757 = _SafeStr_6786.getChildByName("music_inventory_scrollbar") as IScrollbarWindow;
         _SafeStr_8504 = _SafeStr_6862.getChildByName("playlist_scrollbar") as IScrollbarWindow;
         if(_SafeStr_8757 == null)
         {
            throw new Error("Window content area is missing \'music_inventory_scrollbar\' window element");
         }
         if(_SafeStr_8504 == null)
         {
            throw new Error("Window content area is missing \'playlist_scrollbar\' window element");
         }
         var _loc1_:_SafeCls_1728 = _SafeStr_4565.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onClose);
         }
      }
      
      private function getMusicInventoryGrid() : IItemGridWindow
      {
         return _SafeStr_6786.getChildByName("music_inventory_itemgrid") as IItemGridWindow;
      }
      
      private function getPlayListEditorItemList() : IItemListWindow
      {
         return _SafeStr_6862.getChildByName("playlist_editor_itemlist") as IItemListWindow;
      }
      
      private function getMusicInventoryStatusContainer() : _SafeCls_1828
      {
         return _SafeStr_6786.getChildByName("preview_play_container") as _SafeCls_1828;
      }
      
      private function getPlayListStatusContainer() : _SafeCls_1828
      {
         return _SafeStr_6862.getChildByName("now_playing_container") as _SafeCls_1828;
      }
      
      private function selectPlayListStatusViewByFurniPlayListState() : void
      {
         var _loc1_:_SafeCls_2657 = _SafeStr_5008.getRoomItemPlaylist();
         if(_loc1_ == null)
         {
            return;
         }
         if(_loc1_.isPlaying)
         {
            _SafeStr_5162.selectView("PLSV_NOW_PLAYING");
         }
         else if(_loc1_.length > 0)
         {
            _SafeStr_5162.selectView("PLSV_START_PLAYBACK");
         }
         else
         {
            _SafeStr_5162.selectView("PLSV_ADD_SONGS");
         }
      }
      
      private function selectMusicStatusViewByMusicState() : void
      {
         if(isPreviewPlaying())
         {
            _SafeStr_4990.show();
            _SafeStr_4990.selectView("MISV_PREVIEW_PLAYING");
         }
         else if(_SafeStr_5008.getSongDiskInventorySize() <= 6)
         {
            _SafeStr_4990.show();
            _SafeStr_4990.selectView("MISV_BUY_MORE");
         }
         else
         {
            _SafeStr_4990.hide();
         }
      }
      
      private function updatePlaylistEditorView() : void
      {
         var _loc4_:int = 0;
         var _loc5_:ISongInfo = null;
         var _loc2_:_SafeCls_2657 = _SafeStr_5008.getRoomItemPlaylist();
         var _loc3_:Array = [];
         var _loc1_:int = -1;
         if(_loc2_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = _loc2_.getEntry(_loc4_);
               if(_loc5_ != null)
               {
                  _loc3_.push(_loc5_);
               }
               _loc4_++;
            }
            _loc1_ = _loc2_.playPosition;
         }
         _SafeStr_5987.refresh(_loc3_,_loc1_);
      }
      
      public function onPlayListUpdated() : void
      {
         var _loc3_:ISongInfo = null;
         updatePlaylistEditorView();
         selectPlayListStatusViewByFurniPlayListState();
         var _loc1_:_SafeCls_2657 = _SafeStr_5008.getRoomItemPlaylist();
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:int = _loc1_.nowPlayingSongId;
         if(_loc2_ != -1)
         {
            _loc3_ = _SafeStr_5008.getSongInfo(_loc2_);
            _SafeStr_5162.nowPlayingTrackName = _loc3_.name;
            _SafeStr_5162.nowPlayingAuthorName = _loc3_.creator;
         }
         _SafeStr_8504.visible = _loc1_.length > 5;
      }
      
      public function onSongDiskInventoryReceived() : void
      {
         _SafeStr_5586.refresh();
         selectMusicStatusViewByMusicState();
         _SafeStr_8757.visible = _SafeStr_5586.itemCount > 9;
      }
      
      public function onNowPlayingChanged(param1:RoomWidgetPlayListEditorNowPlayingEvent) : void
      {
         var _loc3_:ISongInfo = null;
         var _loc2_:ISongInfo = null;
         switch(param1.type)
         {
            case "RWPLENPE_SONG_CHANGED":
               selectPlayListStatusViewByFurniPlayListState();
               _SafeStr_5987.setItemIndexPlaying(param1.position);
               if(param1.id != -1)
               {
                  _loc3_ = _SafeStr_5008.getSongInfo(param1.id);
                  _SafeStr_5162.nowPlayingTrackName = _loc3_ != null ? _loc3_.name : "";
                  _SafeStr_5162.nowPlayingAuthorName = _loc3_ != null ? _loc3_.creator : "";
               }
               break;
            case "RWPLENPE_USER_PLAY_SONG":
               _SafeStr_5586.setPreviewIconToPause();
               _loc2_ = _SafeStr_5008.getSongInfo(param1.id);
               _SafeStr_4990.songName = _loc2_ != null ? _loc2_.name : "";
               _SafeStr_4990.songName = _loc2_ != null ? _loc2_.name : "";
               _SafeStr_4990.authorName = _loc2_ != null ? _loc2_.creator : "";
               selectMusicStatusViewByMusicState();
               break;
            case "RWPLENPW_USER_STOP_SONG":
               _SafeStr_5586.setPreviewIconToPlay();
               selectMusicStatusViewByMusicState();
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function isPreviewPlaying() : Boolean
      {
         return _SafeStr_5008.getSongIdPlayingAtPriority(2) != -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2082 = "_-K1O"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2657 = "_-Y1j"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4990 = "_-R2Y"
 * @identifier _SafeStr_5008 = "_-L2c"
 * @identifier _SafeStr_5162 = "_-P24"
 * @identifier _SafeStr_5586 = "_-M2h"
 * @identifier _SafeStr_5987 = "_-CT"
 * @identifier _SafeStr_6786 = "_-Y2R"
 * @identifier _SafeStr_6862 = "_-GA"
 * @identifier _SafeStr_8504 = "_-Q13"
 * @identifier _SafeStr_8757 = "_-uK"
 */
