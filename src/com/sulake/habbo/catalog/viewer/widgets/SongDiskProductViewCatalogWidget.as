package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_2389._SafeCls_3346;
   import _SafePkg_1902._SafeCls_2775;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   
   public class SongDiskProductViewCatalogWidget extends ProductViewCatalogWidget
   {
      
      private var _soundManager:_SafeCls_95;
      
      private var _SafeStr_4568:IConnection;
      
      private var _playPreviewContainer:_SafeCls_1828;
      
      private var _SafeStr_5643:_SafeCls_2013;
      
      private var _SafeStr_7289:_SafeCls_1728;
      
      private var _SafeStr_5576:int = -1;
      
      private var _officialSongId:String = "";
      
      private var _SafeStr_10993:String = "";
      
      private var _officialSongIdListener:IMessageEvent = null;
      
      public function SongDiskProductViewCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1,param2);
         _SafeStr_5643 = _window.findChildByName("listen") as _SafeCls_2013;
         _SafeStr_7289 = _window.findChildByName("ctlg_song_length");
         if(_SafeStr_5643 != null)
         {
            _SafeStr_5643.addEventListener("WME_CLICK",onClickPlay);
            _SafeStr_5643.disable();
         }
         _playPreviewContainer = _window.findChildByName("playPreviewContainer") as _SafeCls_1828;
         if(_playPreviewContainer != null)
         {
            _playPreviewContainer.visible = false;
         }
         _soundManager = param2.soundManager;
         if(_soundManager != null)
         {
            _soundManager.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
         }
         _SafeStr_4568 = param2.connection;
         if(_SafeStr_4568 && !_officialSongIdListener)
         {
            _officialSongIdListener = new _SafeCls_3346(onOfficialSongIdMessageEvent);
            _SafeStr_4568.addMessageEvent(_officialSongIdListener);
         }
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5643 != null)
         {
            _SafeStr_5643.removeEventListener("WME_CLICK",onClickPlay);
         }
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
            if(_soundManager.events != null)
            {
               _soundManager.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
            _soundManager = null;
            if(_SafeStr_4568 && _officialSongIdListener)
            {
               _SafeStr_4568.removeMessageEvent(_officialSongIdListener);
               _officialSongIdListener = null;
            }
            _SafeStr_4568 = null;
         }
         super.dispose();
      }
      
      override public function closed() : void
      {
         super.closed();
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(page.offers.length == 0)
         {
            return false;
         }
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         return true;
      }
      
      private function onClickPlay(param1:WindowMouseEvent) : void
      {
         if(_soundManager != null && _soundManager.musicController != null)
         {
            forceNoFadeoutOnPlayingSong(0);
            forceNoFadeoutOnPlayingSong(3);
            _soundManager.musicController.playSong(_SafeStr_5576,3,15,40,0.5,2);
         }
      }
      
      private function forceNoFadeoutOnPlayingSong(param1:int) : void
      {
         var _loc2_:ISongInfo = null;
         var _loc3_:int = _soundManager.musicController.getSongIdPlayingAtPriority(param1);
         if(_loc3_ != -1)
         {
            _loc2_ = _soundManager.musicController.getSongInfo(_loc3_);
            if(_loc2_.soundObject != null)
            {
               _loc2_.soundObject.fadeOutSeconds = 0;
            }
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null || param1.offer == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1970 = param1.offer.product;
         if(_loc2_.extraParam.length > 0)
         {
            _SafeStr_5576 = parseInt(_loc2_.extraParam);
            if(_SafeStr_5576 == 0)
            {
               _officialSongId = _loc2_.extraParam;
               if(_SafeStr_4568)
               {
                  _SafeStr_4568.send(new _SafeCls_2775(_officialSongId));
               }
            }
            if(_playPreviewContainer != null)
            {
               _playPreviewContainer.visible = true;
            }
         }
         else
         {
            _SafeStr_5576 = -1;
         }
         updateView();
      }
      
      private function updateView() : void
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:String = null;
         var _loc6_:String = null;
         var _loc3_:_SafeCls_85 = null;
         var _loc7_:String = null;
         var _loc2_:Boolean = false;
         var _loc5_:int = getSongLength();
         if(_loc5_ >= 0)
         {
            _loc1_ = _loc5_ / 60;
            _loc4_ = _loc5_ % 60;
            _loc8_ = "" + _loc1_;
            _loc6_ = "" + _loc4_;
            if(_loc4_ < 10)
            {
               _loc6_ = "0" + _loc6_;
            }
            _loc3_ = (page.viewer.catalog as HabboCatalog).localization;
            _loc3_.registerParameter("catalog.song.length","min",_loc8_);
            _loc7_ = _loc3_.registerParameter("catalog.song.length","sec",_loc6_);
            _loc2_ = true;
            if(_SafeStr_7289 != null)
            {
               _SafeStr_7289.caption = _loc7_;
            }
         }
         else if(_SafeStr_7289 != null)
         {
            _SafeStr_7289.caption = "";
         }
         if(_SafeStr_5643 != null)
         {
            if(_loc2_)
            {
               _SafeStr_5643.enable();
            }
            else
            {
               _SafeStr_5643.disable();
            }
         }
      }
      
      private function getSongLength() : int
      {
         var _loc1_:ISongInfo = null;
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _loc1_ = _soundManager.musicController.getSongInfo(_SafeStr_5576);
            if(_loc1_ != null)
            {
               return _loc1_.length / 1000;
            }
            _soundManager.musicController.requestSongInfoWithoutSamples(_SafeStr_5576);
         }
         return -1;
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         if(param1.id == _SafeStr_5576)
         {
            updateView();
         }
      }
      
      private function onOfficialSongIdMessageEvent(param1:_SafeCls_3346) : void
      {
         if(param1.getParser().officialSongId == _officialSongId)
         {
            _SafeStr_5576 = param1.getParser().songId;
            updateView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2775 = "_-e0"
 * @identifier _SafeCls_3346 = "_-025"
 * @identifier _SafePkg_1902 = "_-B1B"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_5576 = "_-G1m"
 * @identifier _SafeStr_5643 = "_-Vw"
 * @identifier _SafeStr_7289 = "_-o6"
 * @identifier _SafeStr_10993 = "_-9Q"
 */
