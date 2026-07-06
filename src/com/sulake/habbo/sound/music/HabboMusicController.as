package com.sulake.habbo.sound.music
{
   import _SafePkg_2389._SafeCls_3428;
   import _SafePkg_2389._SafeCls_2390;
   import _SafePkg_2389._SafeCls_3625;
   import _SafePkg_1902._SafeCls_3734;
   import _SafePkg_1902._SafeCls_2691;
   import _SafePkg_1902._SafeCls_3365;
   import _SafePkg_2899._SafeCls_3657;
   import _SafePkg_2899._SafeCls_2898;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.sound.*;
   import com.sulake.habbo.sound.events.NowPlayingEvent;
   import com.sulake.habbo.sound.events.SongDiskInventoryReceivedEvent;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.sound.events.SoundCompleteEvent;
   import com.sulake.habbo.sound.trax.TraxSequencer;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HabboMusicController implements _SafeCls_2082, _SafeCls_47
   {
      
      public static const SKIP_POSITION_SET:int = -1;
      
      private static const MAXIMUM_NOTIFY_PRIORITY:int = 0;
      
      private var _soundManager:HabboSoundManagerFlash10;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_4546:IEventDispatcher;
      
      private var _roomEvents:IEventDispatcher;
      
      private var _SafeStr_5061:_SafeCls_481;
      
      private var _SafeStr_5660:_SafeCls_481;
      
      private var _SafeStr_5755:Array;
      
      private var _SafeStr_5340:_SafeCls_2657 = null;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5254:Array;
      
      private var _SafeStr_6395:Array;
      
      private var _SafeStr_4938:int = -1;
      
      private var _SafeStr_7098:int = -1;
      
      private var _SafeStr_8293:int = -1;
      
      private var _SafeStr_6536:Timer;
      
      private var _SafeStr_5290:_SafeCls_481;
      
      private var _SafeStr_6255:Array;
      
      private var _messageEvents:Array;
      
      private var _SafeStr_9913:int = -1;
      
      private var _previousNotificationTime:int = -1;
      
      public function HabboMusicController(param1:HabboSoundManagerFlash10, param2:IEventDispatcher, param3:IEventDispatcher, param4:IConnection)
      {
         var _loc5_:int = 0;
         _SafeStr_5061 = new _SafeCls_481();
         _SafeStr_5660 = new _SafeCls_481();
         _SafeStr_5755 = [];
         _SafeStr_5254 = [];
         _SafeStr_6395 = [];
         _SafeStr_5290 = new _SafeCls_481();
         _SafeStr_6255 = [];
         _messageEvents = [];
         super();
         _soundManager = param1;
         _SafeStr_4546 = param2;
         _roomEvents = param3;
         _SafeStr_4568 = param4;
         _messageEvents.push(new _SafeCls_3428(onSongInfoMessage));
         _messageEvents.push(new _SafeCls_3625(onSongDiskInventoryMessage));
         for each(var _loc6_ in _messageEvents)
         {
            _SafeStr_4568.addMessageEvent(_loc6_);
         }
         _roomEvents.addEventListener("ROSM_JUKEBOX_INIT",onJukeboxInit);
         _roomEvents.addEventListener("ROSM_JUKEBOX_DISPOSE",onJukeboxDispose);
         _roomEvents.addEventListener("ROSM_SOUND_MACHINE_INIT",onSoundMachineInit);
         _roomEvents.addEventListener("ROSM_SOUND_MACHINE_DISPOSE",onSoundMachineDispose);
         _SafeStr_6536 = new Timer(1000);
         _SafeStr_6536.start();
         _SafeStr_6536.addEventListener("timer",sendNextSongRequestMessage);
         _SafeStr_4546.addEventListener("SCE_TRAX_SONG_COMPLETE",onSongFinishedPlayingEvent);
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _SafeStr_5254[_loc5_] = null;
            _SafeStr_6395[_loc5_] = 0;
            _loc5_++;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get events() : IEventDispatcher
      {
         return _SafeStr_4546;
      }
      
      protected function onSongFinishedPlayingEvent(param1:SoundCompleteEvent) : void
      {
         var _loc2_:int = 0;
         _SafeCls_51.log("Song " + param1.id + " finished playing");
         if(getSongIdPlayingAtPriority(_SafeStr_4938) == param1.id)
         {
            if(getTopRequestPriority() == _SafeStr_4938 && getSongRequestCountAtPriority(_SafeStr_4938) == _SafeStr_8293)
            {
               resetSongStartRequest(_SafeStr_4938);
            }
            _loc2_ = _SafeStr_4938;
            playSongWithHighestPriority();
            if(_loc2_ >= 2)
            {
               _SafeStr_4546.dispatchEvent(new NowPlayingEvent("NPW_USER_STOP_SONG",_loc2_,param1.id,-1));
            }
         }
      }
      
      public function dispose() : void
      {
         var _loc3_:int = 0;
         var _loc1_:SongDataEntry = null;
         var _loc2_:_SafeCls_2097 = null;
         if(!_disposed)
         {
            _soundManager = null;
            _SafeStr_5755 = null;
            if(_SafeStr_4568)
            {
               for each(var _loc4_ in _messageEvents)
               {
                  _SafeStr_4568.removeMessageEvent(_loc4_);
                  _loc4_.dispose();
               }
               _messageEvents = null;
               _SafeStr_4568 = null;
            }
            if(_SafeStr_5340)
            {
               _SafeStr_5340.dispose();
               _SafeStr_5340 = null;
            }
            if(_SafeStr_5061)
            {
               _loc3_ = 0;
               while(_loc3_ < _SafeStr_5061.length)
               {
                  _loc1_ = _SafeStr_5061.getWithIndex(_loc3_) as SongDataEntry;
                  _loc2_ = _loc1_.soundObject as _SafeCls_2097;
                  if(_loc2_ != null)
                  {
                     _loc2_.stop();
                  }
                  _loc1_.soundObject = null;
                  _loc3_++;
               }
               _SafeStr_5061.dispose();
               _SafeStr_5061 = null;
            }
            if(_SafeStr_5660 != null)
            {
               _SafeStr_5660.dispose();
               _SafeStr_5660 = null;
            }
            _SafeStr_6536.stop();
            _SafeStr_6536 = null;
            if(_roomEvents)
            {
               _roomEvents.removeEventListener("ROSM_JUKEBOX_INIT",onJukeboxInit);
               _roomEvents.removeEventListener("ROSM_JUKEBOX_DISPOSE",onJukeboxDispose);
               _roomEvents.removeEventListener("ROSM_SOUND_MACHINE_INIT",onSoundMachineInit);
               _roomEvents.removeEventListener("ROSM_SOUND_MACHINE_DISPOSE",onSoundMachineDispose);
            }
            if(_SafeStr_5290 != null)
            {
               _SafeStr_5290.dispose();
               _SafeStr_5290 = null;
            }
            _disposed = true;
         }
      }
      
      public function getRoomItemPlaylist(param1:int = -1) : _SafeCls_2657
      {
         return _SafeStr_5340;
      }
      
      private function addSongStartRequest(param1:int, param2:int, param3:Number, param4:Number, param5:Number, param6:Number) : Boolean
      {
         if(param1 < 0 || param1 >= 4)
         {
            return false;
         }
         var _loc7_:SongStartRequestData = new SongStartRequestData(param2,param3,param4,param5,param6);
         _SafeStr_5254[param1] = _loc7_;
         _SafeStr_6395[param1] += 1;
         return true;
      }
      
      private function getSongStartRequest(param1:int) : SongStartRequestData
      {
         return _SafeStr_5254[param1];
      }
      
      private function getSongIdRequestedAtPriority(param1:int) : int
      {
         if(param1 < 0 || param1 >= 4)
         {
            return -1;
         }
         if(_SafeStr_5254[param1] == null)
         {
            return -1;
         }
         var _loc2_:SongStartRequestData = _SafeStr_5254[param1];
         return _loc2_.songId;
      }
      
      private function getSongRequestCountAtPriority(param1:int) : int
      {
         if(param1 < 0 || param1 >= 4)
         {
            return -1;
         }
         return _SafeStr_6395[param1];
      }
      
      private function getTopRequestPriority() : int
      {
         var _loc1_:int = 0;
         _loc1_ = _SafeStr_5254.length - 1;
         while(_loc1_ >= 0)
         {
            if(_SafeStr_5254[_loc1_] != null)
            {
               return _loc1_;
            }
            _loc1_--;
         }
         return -1;
      }
      
      private function resetSongStartRequest(param1:int) : void
      {
         if(param1 >= 0 && param1 < 4)
         {
            _SafeStr_5254[param1] = null;
         }
      }
      
      private function reRequestSongAtPriority(param1:int) : void
      {
         var _loc2_:int = param1;
         var _loc3_:Number = _SafeStr_6395[_loc2_] + 1;
         _SafeStr_6395[_loc2_] = _loc3_;
      }
      
      private function processSongEntryForPlaying(param1:int, param2:Boolean = true) : Boolean
      {
         var _loc4_:SongDataEntry = getSongDataEntry(param1);
         if(_loc4_ == null)
         {
            addSongInfoRequest(param1);
            return false;
         }
         if(_loc4_.soundObject == null)
         {
            _loc4_.soundObject = _soundManager.loadTraxSong(_loc4_.id,_loc4_.songData);
         }
         var _loc3_:_SafeCls_2097 = _loc4_.soundObject;
         if(!_loc3_.ready)
         {
            return false;
         }
         return true;
      }
      
      public function playSong(param1:int, param2:int, param3:Number = 0, param4:Number = 0, param5:Number = 0.5, param6:Number = 0.5) : Boolean
      {
         _SafeCls_51.log("Requesting " + param1 + " for playing");
         if(!addSongStartRequest(param2,param1,param3,param4,param5,param6))
         {
            return false;
         }
         if(!processSongEntryForPlaying(param1))
         {
            return false;
         }
         if(param2 >= _SafeStr_4938)
         {
            playSongObject(param2,param1);
         }
         else
         {
            _SafeCls_51.log("Higher priority song blocked playing. Stored song " + param1 + " for priority " + param2);
         }
         return true;
      }
      
      private function playSongWithHighestPriority() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_4938 = -1;
         _SafeStr_7098 = -1;
         _SafeStr_8293 = -1;
         var _loc1_:int = getTopRequestPriority();
         _loc2_ = _loc1_;
         while(_loc2_ >= 0)
         {
            _loc3_ = getSongIdRequestedAtPriority(_loc2_);
            if(_loc3_ >= 0 && playSongObject(_loc2_,_loc3_))
            {
               return;
            }
            _loc2_--;
         }
      }
      
      public function stop(param1:int) : void
      {
         var _loc2_:Boolean = param1 == _SafeStr_4938;
         var _loc3_:Boolean = getTopRequestPriority() == param1;
         if(_loc2_)
         {
            resetSongStartRequest(param1);
            stopSongAtPriority(param1);
         }
         else
         {
            resetSongStartRequest(param1);
            if(_loc3_)
            {
               reRequestSongAtPriority(_SafeStr_4938);
            }
         }
      }
      
      private function stopSongAtPriority(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:SongDataEntry = null;
         if(param1 == _SafeStr_4938 && _SafeStr_4938 >= 0)
         {
            _loc3_ = getSongIdPlayingAtPriority(param1);
            if(_loc3_ >= 0)
            {
               _loc2_ = getSongDataEntry(_loc3_);
               stopSongDataEntry(_loc2_);
               return true;
            }
         }
         return false;
      }
      
      private function stopSongDataEntry(param1:SongDataEntry) : void
      {
         var _loc2_:_SafeCls_2097 = null;
         if(param1 != null)
         {
            _SafeCls_51.log("Stopping current song " + param1.id);
            _loc2_ = param1.soundObject;
            if(_loc2_ != null)
            {
               _loc2_.stop();
            }
         }
      }
      
      private function getSongDataEntry(param1:int) : SongDataEntry
      {
         var _loc2_:SongDataEntry = null;
         if(_SafeStr_5061 != null)
         {
            _loc2_ = _SafeStr_5061.getValue(param1) as SongDataEntry;
         }
         return _loc2_;
      }
      
      public function updateVolume(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SongDataEntry = null;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc4_ = getSongIdPlayingAtPriority(_loc3_);
            if(_loc4_ >= 0)
            {
               _loc2_ = getSongDataEntry(_loc4_) as SongDataEntry;
               if(_loc2_ != null && _loc2_.soundObject != null)
               {
                  _loc2_.soundObject.volume = param1;
               }
            }
            _loc3_++;
         }
      }
      
      public function onSongLoaded(param1:int) : void
      {
         var _loc3_:int = 0;
         _SafeCls_51.log("Song loaded : " + param1);
         var _loc2_:int = getTopRequestPriority();
         if(_loc2_ >= 0)
         {
            _loc3_ = getSongIdRequestedAtPriority(_loc2_);
            if(param1 == _loc3_)
            {
               playSongObject(_loc2_,param1);
            }
         }
      }
      
      public function addSongInfoRequest(param1:int) : void
      {
         requestSong(param1,true);
      }
      
      public function requestSongInfoWithoutSamples(param1:int) : void
      {
         requestSong(param1,false);
      }
      
      private function requestSong(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_5660.getValue(param1) == null)
         {
            _SafeStr_5660.add(param1,param2);
            _SafeStr_5755.push(param1);
         }
      }
      
      public function getSongInfo(param1:int) : ISongInfo
      {
         var _loc2_:SongDataEntry = getSongDataEntry(param1);
         if(_loc2_ == null)
         {
            requestSongInfoWithoutSamples(param1);
         }
         return _loc2_;
      }
      
      public function requestUserSongDisks() : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         _SafeStr_4568.send(new _SafeCls_2691());
      }
      
      public function getSongDiskInventorySize() : int
      {
         return _SafeStr_5290.length;
      }
      
      public function getSongDiskInventoryDiskId(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_5290.length)
         {
            return _SafeStr_5290.getKey(param1);
         }
         return -1;
      }
      
      public function getSongDiskInventorySongId(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_5290.length)
         {
            return _SafeStr_5290.getWithIndex(param1);
         }
         return -1;
      }
      
      public function getSongIdPlayingAtPriority(param1:int) : int
      {
         if(param1 != _SafeStr_4938)
         {
            return -1;
         }
         return _SafeStr_7098;
      }
      
      public function samplesUnloaded(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc3_:SongDataEntry = null;
         var _loc4_:TraxSequencer = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_5061.length)
         {
            _loc3_ = _SafeStr_5061.getWithIndex(_loc5_) as SongDataEntry;
            _loc4_ = _loc3_.soundObject as TraxSequencer;
            if(_loc3_.id != _SafeStr_7098 && _loc4_ != null && _loc4_.ready)
            {
               _loc2_ = _loc4_.traxData.getSampleIds();
               _loc6_ = 0;
               while(_loc6_ < param1.length)
               {
                  if(_loc2_.indexOf(param1[_loc6_]) != -1)
                  {
                     _loc3_.soundObject = null;
                     _loc4_.dispose();
                     _SafeCls_51.log("Unloaded " + _loc3_.name + " by " + _loc3_.creator);
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
      }
      
      public function get samplesIdsInUse() : Array
      {
         var _loc5_:int = 0;
         var _loc3_:SongStartRequestData = null;
         var _loc2_:SongDataEntry = null;
         var _loc1_:TraxSequencer = null;
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_5254.length)
         {
            if(_SafeStr_5254[_loc5_] != null)
            {
               _loc3_ = _SafeStr_5254[_loc5_];
               _loc2_ = _SafeStr_5061.getValue(_loc3_.songId);
               if(_loc2_ != null)
               {
                  _loc1_ = _loc2_.soundObject as TraxSequencer;
                  if(_loc1_ != null)
                  {
                     _loc4_ = _loc4_.concat(_loc1_.traxData.getSampleIds());
                  }
               }
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function sendNextSongRequestMessage(param1:TimerEvent) : void
      {
         if(_SafeStr_5755.length < 1)
         {
            return;
         }
         if(_SafeStr_4568 == null)
         {
            return;
         }
         _SafeStr_4568.send(new _SafeCls_3365(_SafeStr_5755));
         _SafeCls_51.log("Requested song info\'s : " + _SafeStr_5755);
         _SafeStr_5755 = [];
      }
      
      private function onSongInfoMessage(param1:IMessageEvent) : void
      {
         var _loc8_:int = 0;
         var _loc9_:_SafeCls_2390 = null;
         var _loc10_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc11_:_SafeCls_2097 = null;
         var _loc12_:SongDataEntry = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_3428 = param1 as _SafeCls_3428;
         var _loc2_:_SafeCls_2898 = _loc3_.getParser() as _SafeCls_2898;
         var _loc7_:Array = _loc2_.songs;
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc9_ = _loc7_[_loc8_];
            _loc10_ = getSongDataEntry(_loc9_.id) == null;
            _loc4_ = areSamplesRequested(_loc9_.id);
            if(_loc10_)
            {
               _loc11_ = null;
               if(_loc4_)
               {
                  _loc11_ = _soundManager.loadTraxSong(_loc9_.id,_loc9_.data);
               }
               _loc12_ = new SongDataEntry(_loc9_.id,_loc9_.length,_loc9_.name,_loc9_.creator,_loc11_);
               _loc12_.songData = _loc9_.data;
               _SafeStr_5061.add(_loc9_.id,_loc12_);
               _loc5_ = getTopRequestPriority();
               _loc6_ = getSongIdRequestedAtPriority(_loc5_);
               if(_loc11_ != null && _loc11_.ready && _loc9_.id == _loc6_)
               {
                  playSongObject(_loc5_,_loc6_);
               }
               _SafeStr_4546.dispatchEvent(new SongInfoReceivedEvent("SIR_TRAX_SONG_INFO_RECEIVED",_loc9_.id));
               while(_SafeStr_6255.indexOf(_loc9_.id) != -1)
               {
                  _SafeStr_6255.splice(_SafeStr_6255.indexOf(_loc9_.id),1);
                  if(_SafeStr_6255.length == 0)
                  {
                     _SafeStr_4546.dispatchEvent(new SongDiskInventoryReceivedEvent("SDIR_SONG_DISK_INVENTORY_RECEIVENT_EVENT"));
                  }
               }
               _SafeCls_51.log("Received song info : " + _loc9_.id);
            }
            _loc8_++;
         }
      }
      
      private function playSongObject(param1:int, param2:int) : Boolean
      {
         if(param2 == -1 || param1 < 0 || param1 >= 4)
         {
            return false;
         }
         var _loc6_:Boolean = false;
         if(stopSongAtPriority(_SafeStr_4938))
         {
            _loc6_ = true;
         }
         var _loc5_:SongDataEntry = getSongDataEntry(param2);
         if(_loc5_ == null)
         {
            _SafeCls_51.log("WARNING: Unable to find song entry id " + param2 + " that was supposed to be loaded.");
            return false;
         }
         var _loc3_:_SafeCls_2097 = _loc5_.soundObject;
         if(_loc3_ == null || !_loc3_.ready)
         {
            return false;
         }
         if(_loc6_)
         {
            _SafeCls_51.log("Waiting previous song to stop before playing song " + param2);
            return true;
         }
         _loc3_.volume = _soundManager.traxVolume;
         var _loc9_:Number = -1;
         var _loc7_:Number = 0;
         var _loc4_:Number = 2;
         var _loc8_:Number = 1;
         var _loc10_:SongStartRequestData = getSongStartRequest(param1);
         if(_loc10_ != null)
         {
            _loc9_ = _loc10_.startPos;
            _loc7_ = _loc10_.playLength;
            _loc4_ = _loc10_.fadeInSeconds;
            _loc8_ = _loc10_.fadeOutSeconds;
         }
         if(_loc9_ >= _loc5_.length / 1000)
         {
            return false;
         }
         if(_loc9_ == -1)
         {
            _loc9_ = 0;
         }
         _loc3_.fadeInSeconds = _loc4_;
         _loc3_.fadeOutSeconds = _loc8_;
         _loc3_.position = _loc9_;
         _loc3_.play(_loc7_);
         _SafeStr_4938 = param1;
         _SafeStr_8293 = getSongRequestCountAtPriority(param1);
         _SafeStr_7098 = param2;
         if(_SafeStr_4938 <= 0)
         {
            notifySongPlaying(_loc5_);
         }
         if(param1 > 0)
         {
            _SafeStr_4546.dispatchEvent(new NowPlayingEvent("NPE_USER_PLAY_SONG",param1,_loc5_.id,-1));
         }
         _SafeCls_51.log("Started playing song " + param2 + " at position " + _loc9_ + " for " + _loc7_ + " seconds (length " + _loc5_.length / 1000 + ") with priority " + param1);
         return true;
      }
      
      private function notifySongPlaying(param1:SongDataEntry) : void
      {
         var _loc3_:int = getTimer();
         if(param1.length >= 8000 && (_SafeStr_9913 != param1.id || _loc3_ > _previousNotificationTime + 8000))
         {
            _soundManager.notifyPlayedSong(param1.name,param1.creator);
            _SafeStr_9913 = param1.id;
            _previousNotificationTime = _loc3_;
         }
      }
      
      private function areSamplesRequested(param1:int) : Boolean
      {
         if(_SafeStr_5660.getValue(param1) == null)
         {
            return false;
         }
         return _SafeStr_5660.getValue(param1);
      }
      
      private function onSongDiskInventoryMessage(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_3625 = param1 as _SafeCls_3625;
         var _loc2_:_SafeCls_3657 = _loc3_.getParser() as _SafeCls_3657;
         _SafeStr_5290.reset();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.songDiskCount)
         {
            _loc5_ = _loc2_.getDiskId(_loc4_);
            _loc6_ = _loc2_.getSongId(_loc4_);
            _SafeStr_5290.add(_loc5_,_loc6_);
            if(_SafeStr_5061.getValue(_loc6_) == null)
            {
               _SafeStr_6255.push(_loc6_);
               requestSongInfoWithoutSamples(_loc6_);
            }
            _loc4_++;
         }
         if(_SafeStr_6255.length == 0)
         {
            _SafeStr_4546.dispatchEvent(new SongDiskInventoryReceivedEvent("SDIR_SONG_DISK_INVENTORY_RECEIVENT_EVENT"));
         }
      }
      
      private function onSoundMachineInit(param1:Event) : void
      {
         disposeRoomPlaylist();
         _SafeStr_5340 = new SoundMachinePlayListController(_soundManager,this,_SafeStr_4546,_roomEvents,_SafeStr_4568) as _SafeCls_2657;
      }
      
      private function onSoundMachineDispose(param1:Event) : void
      {
         disposeRoomPlaylist();
      }
      
      private function onJukeboxInit(param1:Event) : void
      {
         disposeRoomPlaylist();
         _SafeStr_5340 = new JukeboxPlayListController(_soundManager,this,_SafeStr_4546,_SafeStr_4568) as _SafeCls_2657;
         _SafeStr_4568.send(new _SafeCls_3734());
      }
      
      private function onJukeboxDispose(param1:Event) : void
      {
         disposeRoomPlaylist();
      }
      
      private function disposeRoomPlaylist() : void
      {
         if(_SafeStr_5340 != null)
         {
            _SafeStr_5340.dispose();
            _SafeStr_5340 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2082 = "_-K1O"
 * @identifier _SafeCls_2097 = "_-dw"
 * @identifier _SafeCls_2390 = "_-Y2q"
 * @identifier _SafeCls_2657 = "_-Y1j"
 * @identifier _SafeCls_2691 = "_-l1B"
 * @identifier _SafeCls_2898 = "_-y6"
 * @identifier _SafeCls_3365 = "_-t1H"
 * @identifier _SafeCls_3428 = "_-B1V"
 * @identifier _SafeCls_3625 = "_-Z2d"
 * @identifier _SafeCls_3657 = "_-11m"
 * @identifier _SafeCls_3734 = "_-c13"
 * @identifier _SafePkg_1902 = "_-B1B"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_4938 = "_-t1A"
 * @identifier _SafeStr_5061 = "_-D1C"
 * @identifier _SafeStr_5254 = "_-W1b"
 * @identifier _SafeStr_5290 = "_-B2a"
 * @identifier _SafeStr_5340 = "_-v9"
 * @identifier _SafeStr_5660 = "_-Hh"
 * @identifier _SafeStr_5755 = "_-c1H"
 * @identifier _SafeStr_6255 = "_-T1u"
 * @identifier _SafeStr_6395 = "_-a16"
 * @identifier _SafeStr_6536 = "_-jb"
 * @identifier _SafeStr_7098 = "_-Z2e"
 * @identifier _SafeStr_8293 = "_-52M"
 * @identifier _SafeStr_9913 = "_-gL"
 */
