package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_2082;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import flash.geom.ColorTransform;
   
   public class MusicInventoryGridView
   {
      
      private var _SafeStr_5008:_SafeCls_2082;
      
      private var _SafeStr_5752:IItemGridWindow;
      
      private var _items:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_4549:PlayListEditorWidget;
      
      private var _SafeStr_4690:MusicInventoryGridItem;
      
      public function MusicInventoryGridView(param1:PlayListEditorWidget, param2:IItemGridWindow, param3:_SafeCls_2082)
      {
         super();
         _SafeStr_5008 = param3;
         _SafeStr_5752 = param2;
         _SafeStr_4549 = param1;
         _SafeStr_4690 = null;
         _SafeStr_5008.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
      }
      
      public function get itemCount() : int
      {
         return _items.length;
      }
      
      public function destroy() : void
      {
         if(_SafeStr_5752 != null)
         {
            _SafeStr_5752.destroyGridItems();
            _SafeStr_5752 = null;
         }
         if(_SafeStr_5008 != null)
         {
            if(_SafeStr_5008.events != null)
            {
               _SafeStr_5008.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
            _SafeStr_5008 = null;
         }
         if(_items)
         {
            _items.reset();
            _items = null;
         }
         _SafeStr_4690 = null;
         _SafeStr_4549 = null;
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:ISongInfo = null;
         var _loc1_:String = null;
         var _loc13_:ColorTransform = null;
         var _loc3_:MusicInventoryGridItem = null;
         var _loc7_:MusicInventoryGridItem = null;
         if(_SafeStr_5752 == null)
         {
            return;
         }
         _SafeStr_5752.removeGridItems();
         var _loc8_:_SafeCls_481 = _items;
         var _loc2_:_SafeCls_481 = new _SafeCls_481();
         var _loc5_:Array = _loc8_.getKeys();
         _items = new _SafeCls_481();
         var _loc6_:int = _SafeStr_5008.getSongDiskInventorySize();
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc9_ = _SafeStr_5008.getSongDiskInventoryDiskId(_loc4_);
            _loc11_ = _SafeStr_5008.getSongDiskInventorySongId(_loc4_);
            _loc12_ = _SafeStr_5008.getSongInfo(_loc11_);
            _loc1_ = null;
            _loc13_ = null;
            if(_loc12_ != null)
            {
               _loc1_ = _loc12_.name;
               _loc13_ = _SafeStr_4549.getDiskColorTransformFromSongData(_loc12_.songData);
            }
            if(_loc5_.indexOf(_loc9_) == -1)
            {
               _loc3_ = new MusicInventoryGridItem(_SafeStr_4549,_loc9_,_loc11_,_loc1_,_loc13_);
            }
            else
            {
               _loc3_ = _loc8_[_loc9_];
               _loc5_.splice(_loc5_.indexOf(_loc9_),1);
            }
            _loc3_.window.procedure = gridItemEventProc;
            _loc3_.toPlayListButton.procedure = gridItemEventProc;
            _SafeStr_5752.addGridItem(_loc3_.window);
            _items.add(_loc9_,_loc3_);
            _loc4_++;
         }
         for each(var _loc10_ in _loc5_)
         {
            _loc7_ = _loc8_[_loc10_];
            _loc7_.destroy();
            _loc8_.remove(_loc10_);
         }
      }
      
      public function setPreviewIconToPause() : void
      {
         if(_SafeStr_4690 != null)
         {
            _SafeStr_4690.playButtonState = 1;
         }
      }
      
      public function setPreviewIconToPlay() : void
      {
         if(_SafeStr_4690 != null)
         {
            _SafeStr_4690.playButtonState = 0;
         }
      }
      
      public function deselectAny() : void
      {
         if(_SafeStr_4690 != null)
         {
            _SafeStr_4690.deselect();
            _SafeStr_4690 = null;
         }
      }
      
      private function gridItemEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:int = 0;
         var _loc5_:MusicInventoryGridItem = null;
         var _loc3_:Boolean = param1.type == "WME_DOUBLE_CLICK";
         if(param1.type == "WME_CLICK" || _loc3_)
         {
            if(param2.name == "button_to_playlist" || _loc3_)
            {
               if(_SafeStr_4690 != null)
               {
                  _SafeStr_4690.deselect();
                  stopPreview();
                  _SafeStr_4549.sendAddToPlayListMessage(_SafeStr_4690.diskId);
                  _SafeStr_4690 = null;
               }
            }
            else if(param2.name == "button_play_pause")
            {
               if(_SafeStr_4690.playButtonState == 0)
               {
                  _SafeStr_4690.playButtonState = 2;
                  _SafeStr_4549.playUserSong(_SafeStr_4690.songId);
               }
               else
               {
                  stopPreview();
               }
            }
            else
            {
               _loc4_ = _SafeStr_5752.getGridItemIndex(param1.window);
               if(_loc4_ != -1)
               {
                  _loc5_ = _items.getWithIndex(_loc4_);
                  if(_loc5_ != _SafeStr_4690)
                  {
                     if(_SafeStr_4690 != null)
                     {
                        _SafeStr_4690.deselect();
                     }
                     _SafeStr_4690 = _loc5_;
                     _SafeStr_4690.select();
                     stopPreview();
                  }
                  if(_SafeStr_4549.mainWindowHandler != null)
                  {
                     _SafeStr_4549.mainWindowHandler.playListEditorView.deselectAny();
                  }
               }
            }
         }
      }
      
      private function stopPreview() : void
      {
         _SafeStr_4549.stopUserSong();
         setPreviewIconToPlay();
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         var _loc4_:ISongInfo = null;
         var _loc2_:String = null;
         var _loc5_:ColorTransform = null;
         var _loc3_:MusicInventoryGridItem = null;
         if(_SafeStr_5008 != null)
         {
            _loc4_ = _SafeStr_5008.getSongInfo(param1.id);
            if(_loc4_ != null)
            {
               _loc2_ = _loc4_.name;
               _loc5_ = _SafeStr_4549.getDiskColorTransformFromSongData(_loc4_.songData);
               _loc3_ = _items[param1.id];
               if(_loc3_ != null)
               {
                  _loc3_.update(param1.id,_loc2_,_loc5_);
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2082 = "_-K1O"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_5008 = "_-L2c"
 * @identifier _SafeStr_5752 = "_-I2W"
 */
