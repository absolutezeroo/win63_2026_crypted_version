package com.sulake.habbo.sound
{
   import _SafePkg_1902._SafeCls_1901;
   import _SafePkg_2140._SafeCls_2139;
   import _SafePkg_2091._SafeCls_2171;
   import _SafePkg_1927._SafeCls_1926;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineObjectPlaySoundEvent;
   import com.sulake.habbo.sound.events.TraxSongLoadEvent;
   import com.sulake.habbo.sound.furni.FurniSamplePlaybackManager;
   import com.sulake.habbo.sound.music.HabboMusicController;
   import com.sulake.habbo.sound.music.TraxSampleManager;
   import com.sulake.habbo.sound.trax.TraxData;
   import com.sulake.habbo.sound.trax.TraxSequencer;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDRoomEngine;
   import flash.events.Event;
   import flash.media.Sound;
   import flash.utils.getTimer;
   
   public class HabboSoundManagerFlash10 extends _SafeCls_50 implements _SafeCls_95, _SafeCls_64
   {
      
      private var _communication:_SafeCls_73;
      
      private var _SafeStr_4568:IConnection;
      
      private var _roomEngine:IRoomEngine;
      
      private var _notifications:_SafeCls_180;
      
      private var _genericVolume:Number = 0;
      
      private var _traxVolume:Number = 1;
      
      private var _furniVolume:Number = 1;
      
      private var _genericSamples:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_6112:int = -1;
      
      private var _SafeStr_5349:TraxSequencer;
      
      private var _SafeStr_5008:_SafeCls_2082;
      
      private var _SafeStr_5590:TraxSampleManager;
      
      private var _SafeStr_6188:FurniSamplePlaybackManager;
      
      private var _SafeStr_6944:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_9792:Boolean = false;
      
      private var _SafeStr_5953:_SafeCls_481 = new _SafeCls_481();
      
      public function HabboSoundManagerFlash10(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null, param4:Boolean = true)
      {
         super(param1,param2,param3);
         if(param4)
         {
            queueInterface(new IIDHabboCommunicationManager(),onCommunicationManagerReady);
            queueInterface(new IIDRoomEngine(),onRoomEngineReady);
            queueInterface(new IIDHabboNotifications(),onNotificationsReady);
         }
         events.addEventListener("TSLE_TRAX_LOAD_COMPLETE",onTraxLoadComplete);
         registerUpdateReceiver(this,1);
         _SafeCls_51.log("Sound manager 10 init");
      }
      
      public function get musicController() : _SafeCls_2082
      {
         return _SafeStr_5008;
      }
      
      public function get genericVolume() : Number
      {
         return _genericVolume;
      }
      
      public function set genericVolume(param1:Number) : void
      {
         updateVolumeSetting(param1,_furniVolume,_traxVolume);
         storeVolumeSetting();
      }
      
      public function get traxVolume() : Number
      {
         return _traxVolume;
      }
      
      public function set traxVolume(param1:Number) : void
      {
         updateVolumeSetting(_genericVolume,_furniVolume,param1);
         storeVolumeSetting();
      }
      
      public function get furniVolume() : Number
      {
         return _furniVolume;
      }
      
      public function set furniVolume(param1:Number) : void
      {
         updateVolumeSetting(_genericVolume,param1,_traxVolume);
         storeVolumeSetting();
      }
      
      public function previewVolume(param1:Number, param2:Number, param3:Number) : void
      {
         updateVolumeSetting(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         _SafeStr_4568 = null;
         if(_SafeStr_5008)
         {
            _SafeStr_5008.dispose();
            _SafeStr_5008 = null;
         }
         if(_SafeStr_5590)
         {
            _SafeStr_5590.dispose();
            _SafeStr_5590 = null;
         }
         if(_genericSamples)
         {
            _genericSamples.dispose();
            _genericSamples = null;
         }
         if(_SafeStr_5953)
         {
            _SafeStr_5953.dispose();
            _SafeStr_5953 = null;
         }
         if(_SafeStr_6188)
         {
            _SafeStr_6188.dispose();
            _SafeStr_6188 = null;
         }
         if(_communication)
         {
            _communication.release(new IIDHabboCommunicationManager());
            _communication = null;
         }
         if(_roomEngine)
         {
            _roomEngine.events.removeEventListener("REPSE_PLAY_SOUND",onRoomEngineObjectPlaySound);
            _roomEngine.events.removeEventListener("REPSE_PLAY_SOUND_AT_PITCH",onRoomEngineObjectPlaySound);
            _roomEngine.release(new IIDRoomEngine());
            _roomEngine = null;
         }
         if(_notifications)
         {
            _notifications.release(new IIDHabboNotifications());
            _notifications = null;
         }
         super.dispose();
      }
      
      public function playSound(param1:String, param2:int = 0) : void
      {
         var _loc5_:int = 0;
         var _loc7_:Sound = null;
         var _loc6_:int = getTimer();
         var _loc3_:Object = _SafeStr_5953.getValue(param1);
         if(_loc3_ !== null)
         {
            _loc5_ = int(_loc3_);
            if(_loc6_ - _loc5_ <= 200)
            {
               return;
            }
         }
         var _loc4_:_SafeCls_2097 = _genericSamples.getValue(param1);
         if(_loc4_ == null)
         {
            _loc7_ = getSoundBySoundId(param1);
            if(_loc7_ != null)
            {
               _loc4_ = new HabboSoundBase(_loc7_,param2);
               _genericSamples.add(param1,_SafeCls_2097(_loc4_));
            }
         }
         _loc4_.volume = _genericVolume;
         _SafeStr_5953.remove(param1);
         _SafeStr_5953.add(param1,_loc6_);
         _loc4_.play();
      }
      
      public function playSoundAtPitch(param1:String, param2:Number) : _SafeCls_2097
      {
         var _loc4_:Sound = getSoundBySoundId(param1);
         if(_loc4_ == null)
         {
            return null;
         }
         var _loc3_:HabboSoundWithPitch = new HabboSoundWithPitch(_loc4_,param2);
         _loc3_.volume = _genericVolume;
         _loc3_.play();
         return _loc3_;
      }
      
      public function stopSound(param1:String) : void
      {
         var _loc2_:_SafeCls_2097 = _genericSamples.getValue(param1);
         if(_loc2_ != null)
         {
            _loc2_.stop();
         }
      }
      
      public function get loadingSongId() : int
      {
         return _SafeStr_6112;
      }
      
      private function onSampleLoadError() : void
      {
         _SafeStr_6112 = -1;
         _SafeStr_5349 = null;
      }
      
      private function getSoundBySoundId(param1:String) : Sound
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case "HBST_call_for_help":
               _loc2_ = "sound_call_for_help";
               break;
            case "HBST_guide_invitation":
               _loc2_ = "sound_guide_received_invitation";
               break;
            case "HBST_guide_request":
               _loc2_ = "sound_guide_help_requested";
               break;
            case "HBST_message_received":
               _loc2_ = "sound_console_new_message";
               break;
            case "HBST_message_sent":
               _loc2_ = "sound_console_message_sent";
               break;
            case "HBST_pixels":
               _loc2_ = "sound_catalogue_duckets";
               break;
            case "HBST_purchase":
               _loc2_ = "sound_catalogue_cash";
               break;
            case "HBST_respect":
               _loc2_ = "sound_respect_received";
               break;
            case "CAMERA_shutter":
               _loc2_ = "sound_camera_shutter";
               break;
            case "HBSTG_snowwar_get_snowball":
            case "HBSTG_snowwar_hit1":
            case "HBSTG_snowwar_hit2":
            case "HBSTG_snowwar_hit3":
            case "HBSTG_snowwar_make_snowball":
            case "HBSTG_snowwar_miss":
            case "HBSTG_snowwar_throw":
            case "HBSTG_snowwar_walk":
            case "HBSTG_ig_countdown":
            case "HBSTG_ig_winning":
            case "HBSTG_ig_losing":
               _loc2_ = param1;
               break;
            case "FURNITURE_cuckoo_clock":
               _loc2_ = param1;
               break;
            default:
               _SafeCls_51.log("HabboSoundManagerFlash10: Unknown sound request: " + param1);
               return null;
         }
         return getSoundByAssetName(_loc2_);
      }
      
      private function getSoundByAssetName(param1:String) : Sound
      {
         var _loc2_:_SafeCls_1742 = assets.getAssetByName(param1);
         return _loc2_.content as Sound;
      }
      
      public function loadTraxSong(param1:int, param2:String) : _SafeCls_2097
      {
         if(_SafeStr_5349 != null)
         {
            return addTraxSongForDownload(param1,param2);
         }
         var _loc3_:TraxSequencer = createTraxInstance(param1,param2);
         if(!_loc3_.ready)
         {
            _SafeStr_5349 = _loc3_;
            _SafeStr_6112 = param1;
         }
         return _loc3_ as _SafeCls_2097;
      }
      
      private function addTraxSongForDownload(param1:int, param2:String) : _SafeCls_2097
      {
         var _loc3_:TraxSequencer = createTraxInstance(param1,param2,false);
         if(!_loc3_.ready)
         {
            _SafeStr_6944.add(param1,_loc3_);
         }
         return _loc3_;
      }
      
      private function createTraxInstance(param1:int, param2:String, param3:Boolean = true) : TraxSequencer
      {
         var _loc5_:TraxData = new TraxData(param2);
         var _loc4_:TraxSequencer = new TraxSequencer(param1,_loc5_,_SafeStr_5590.traxSamples,events);
         _loc4_.volume = _genericVolume;
         validateSampleAvailability(_loc4_,param3);
         return _loc4_;
      }
      
      private function validateSampleAvailability(param1:TraxSequencer, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc6_:TraxData = param1.traxData;
         var _loc5_:Array = _loc6_.getSampleIds();
         var _loc3_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_SafeStr_5590.traxSamples.getValue(int(_loc5_[_loc4_])) == null)
            {
               if(param2)
               {
                  _SafeStr_5590.loadSample(int(_loc5_[_loc4_]));
               }
               _loc3_ = true;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            param1.ready = false;
         }
         else
         {
            param1.ready = true;
         }
      }
      
      public function notifyPlayedSong(param1:String, param2:String) : void
      {
         if(_notifications == null)
         {
            return;
         }
         _notifications.addSongPlayingNotification(param1,param2);
      }
      
      private function onCommunicationManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         var _loc3_:IConnection = null;
         if(param2 != null)
         {
            _communication = _SafeCls_73(param2);
            _loc3_ = _communication.connection;
            if(_loc3_ != null)
            {
               onConnectionReady(_loc3_);
               init();
            }
         }
      }
      
      private function onRoomEngineReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(param2 == null)
         {
            return;
         }
         _roomEngine = IRoomEngine(param2);
         init();
      }
      
      private function onNotificationsReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(param2 == null)
         {
            return;
         }
         _notifications = _SafeCls_180(param2);
      }
      
      private function onConnectionReady(param1:IConnection) : void
      {
         if(disposed)
         {
            return;
         }
         if(param1 != null)
         {
            _SafeStr_4568 = param1;
         }
         init();
      }
      
      private function init() : void
      {
         if(_SafeStr_4568 == null || _roomEngine == null || _SafeStr_5008 != null)
         {
            return;
         }
         _SafeStr_5008 = new HabboMusicController(this,events,_roomEngine.events,_SafeStr_4568);
         _SafeStr_5590 = new TraxSampleManager(this,onSampleLoadError);
         _SafeStr_6188 = new FurniSamplePlaybackManager(this,_roomEngine.events);
         _roomEngine.events.addEventListener("REPSE_PLAY_SOUND",onRoomEngineObjectPlaySound);
         _roomEngine.events.addEventListener("REPSE_PLAY_SOUND_AT_PITCH",onRoomEngineObjectPlaySound);
         _SafeStr_4568.addMessageEvent(new _SafeCls_2139(onSoundSettingsEvent));
         _SafeStr_4568.send(new _SafeCls_1901());
      }
      
      protected function setMusicController(param1:_SafeCls_2082) : void
      {
         _SafeStr_5008 = param1;
      }
      
      private function onTraxLoadComplete(param1:Event) : void
      {
         var _loc2_:TraxSongLoadEvent = param1 as TraxSongLoadEvent;
         if(_loc2_ == null)
         {
            return;
         }
         if(_SafeStr_5349 == null)
         {
            return;
         }
         _SafeStr_5349.ready = true;
         if(_SafeStr_5008 == null)
         {
            return;
         }
         _SafeStr_5008.onSongLoaded(_loc2_.id);
         _SafeStr_5349 = null;
         _SafeStr_6112 = -1;
      }
      
      private function storeVolumeSetting() : void
      {
         if(_SafeStr_4568 != null)
         {
            _SafeStr_4568.send(new _SafeCls_2171(int(_traxVolume * 100),int(_furniVolume * 100),int(_genericVolume * 100)));
         }
      }
      
      private function updateVolumeSetting(param1:Number, param2:Number, param3:Number) : void
      {
         if(_SafeStr_9792)
         {
            _genericVolume = 0;
            _furniVolume = 0;
            _traxVolume = 0;
            _SafeStr_5008.updateVolume(0);
            _SafeStr_6188.updateVolume(0);
         }
         else
         {
            _genericVolume = param1;
            _furniVolume = param2;
            _traxVolume = param3;
            _SafeStr_5008.updateVolume(param3);
            _SafeStr_6188.updateVolume(param2);
         }
      }
      
      private function onSoundSettingsEvent(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2139 = param1 as _SafeCls_2139;
         var _loc2_:_SafeCls_1926 = _loc3_.getParser() as _SafeCls_1926;
         var _loc4_:Number = _loc2_.uiVolume;
         if(_loc4_ == 1)
         {
            _loc4_ = 100;
         }
         updateVolumeSetting(_loc4_ / 100,_loc2_.furniVolume / 100,_loc2_.traxVolume / 100);
      }
      
      private function loadNextSong() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TraxSequencer = null;
         if(_SafeStr_5349 == null && _SafeStr_6944.length > 0)
         {
            _loc2_ = _SafeStr_6944.getKey(0);
            _loc1_ = _SafeStr_6944.remove(_loc2_);
            if(_loc1_ != null && !_loc1_.disposed)
            {
               validateSampleAvailability(_loc1_,true);
               if(_loc1_.ready)
               {
                  events.dispatchEvent(new TraxSongLoadEvent("TSLE_TRAX_LOAD_COMPLETE",_loc2_));
               }
               else
               {
                  _SafeStr_5349 = _loc1_;
                  _SafeStr_6112 = _loc2_;
               }
            }
         }
      }
      
      private function onRoomEngineObjectPlaySound(param1:Event) : void
      {
         var _loc2_:RoomEngineObjectPlaySoundEvent = RoomEngineObjectPlaySoundEvent(param1);
         if(param1.type == "REPSE_PLAY_SOUND")
         {
            playSound(_loc2_.soundId);
         }
         if(param1.type == "REPSE_PLAY_SOUND_AT_PITCH")
         {
            playSoundAtPitch(_loc2_.soundId,_loc2_.pitch);
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_5590 != null)
         {
            _SafeStr_5590.update(param1);
         }
         loadNextSong();
      }
      
      public function mute(param1:Boolean) : void
      {
         _SafeStr_9792 = param1;
         updateVolumeSetting(_genericVolume,_furniVolume,_traxVolume);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1901 = "_-yA"
 * @identifier _SafeCls_1926 = "_-Wi"
 * @identifier _SafeCls_2082 = "_-K1O"
 * @identifier _SafeCls_2097 = "_-dw"
 * @identifier _SafeCls_2139 = "_-L1L"
 * @identifier _SafeCls_2171 = "_-mn"
 * @identifier _SafePkg_1902 = "_-B1B"
 * @identifier _SafePkg_1927 = "_-w1C"
 * @identifier _SafePkg_2091 = "_-M1e"
 * @identifier _SafePkg_2140 = "_-G1B"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_5008 = "_-L2c"
 * @identifier _SafeStr_5349 = "_-L2N"
 * @identifier _SafeStr_5590 = "_-Z1b"
 * @identifier _SafeStr_5953 = "_-6u"
 * @identifier _SafeStr_6112 = "_-o1p"
 * @identifier _SafeStr_6188 = "_-yY"
 * @identifier _SafeStr_6944 = "_-it"
 * @identifier _SafeStr_9792 = "_-gs"
 */
