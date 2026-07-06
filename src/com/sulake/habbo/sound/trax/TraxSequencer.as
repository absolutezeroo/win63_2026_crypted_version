package com.sulake.habbo.sound.trax
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.sound._SafeCls_2097;
   import com.sulake.habbo.sound.events.SoundCompleteEvent;
   import flash.events.IEventDispatcher;
   import flash.events.SampleDataEvent;
   import flash.events.TimerEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class TraxSequencer implements _SafeCls_2097, _SafeCls_47
   {
      
      private static const SAMPLES_PER_SECOND:Number = 44100;
      
      private static const BUFFER_LENGTH:uint = 8192;
      
      private static const SAMPLES_BAR_LENGTH:uint = 88000;
      
      private static const BAR_LENGTH:uint = 88000;
      
      private static const SAMPLES_PER_BAR:Number = 88200;
      
      private static const ROUND_UP_THRESHOLD_BIAS:Number = 0.875;
      
      private static const MIXING_BUFFER:Vector.<int> = new Vector.<int>(8192,true);
      
      private static const INTERPOLATION_BUFFER:Vector.<int> = new Vector.<int>(8192,true);
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4546:IEventDispatcher;
      
      private var _volume:Number;
      
      private var _sound:Sound;
      
      private var _SafeStr_5306:SoundChannel;
      
      private var _SafeStr_5352:TraxData;
      
      private var _samples:_SafeCls_481;
      
      private var _SafeStr_6382:Boolean;
      
      private var _SafeStr_8191:int;
      
      private var _playLengthSamples:int = 0;
      
      private var _SafeStr_4892:uint;
      
      private var _SafeStr_5125:Array;
      
      private var _SafeStr_6641:Boolean;
      
      private var _SafeStr_5611:Boolean = true;
      
      private var _lengthSamples:uint;
      
      private var _SafeStr_8591:uint = 30;
      
      private var _SafeStr_5689:Boolean;
      
      private var _SafeStr_5503:Boolean;
      
      private var _fadeInLengthSamples:int;
      
      private var _fadeOutLengthSamples:int;
      
      private var _SafeStr_5884:int;
      
      private var _SafeStr_5064:int;
      
      private var _SafeStr_5865:Timer;
      
      private var _SafeStr_5387:Timer;
      
      private var _useCutMode:Boolean;
      
      private var _SafeStr_6450:int = 0;
      
      private var _SafeStr_8233:int = 0;
      
      public function TraxSequencer(param1:int, param2:TraxData, param3:_SafeCls_481, param4:IEventDispatcher)
      {
         super();
         _SafeStr_4546 = param4;
         _SafeStr_8191 = param1;
         _volume = 1;
         _sound = new Sound();
         _SafeStr_5306 = null;
         _samples = param3;
         _SafeStr_5352 = param2;
         _SafeStr_6382 = true;
         _SafeStr_4892 = 0;
         _SafeStr_5125 = [];
         _SafeStr_6641 = false;
         _lengthSamples = 0;
         _SafeStr_5611 = false;
         _SafeStr_5689 = false;
         _SafeStr_5503 = false;
         _fadeInLengthSamples = 0;
         _fadeOutLengthSamples = 0;
         _SafeStr_5884 = 0;
         _SafeStr_5064 = 0;
      }
      
      public function set position(param1:Number) : void
      {
         _SafeStr_4892 = param1 * 44100;
      }
      
      public function get volume() : Number
      {
         return _volume;
      }
      
      public function get position() : Number
      {
         return _SafeStr_4892 / 44100;
      }
      
      public function get ready() : Boolean
      {
         return _SafeStr_6382;
      }
      
      public function set ready(param1:Boolean) : void
      {
         _SafeStr_6382 = param1;
      }
      
      public function get finished() : Boolean
      {
         return _SafeStr_5611;
      }
      
      public function get fadeOutSeconds() : Number
      {
         return _fadeOutLengthSamples / 44100;
      }
      
      public function set fadeOutSeconds(param1:Number) : void
      {
         _fadeOutLengthSamples = param1 * 44100;
      }
      
      public function get fadeInSeconds() : Number
      {
         return _fadeInLengthSamples / 44100;
      }
      
      public function set fadeInSeconds(param1:Number) : void
      {
         _fadeInLengthSamples = param1 * 44100;
      }
      
      public function get traxData() : TraxData
      {
         return _SafeStr_5352;
      }
      
      public function set volume(param1:Number) : void
      {
         _volume = param1;
         if(_SafeStr_5306 != null)
         {
            _SafeStr_5306.soundTransform = new SoundTransform(_volume);
         }
      }
      
      public function get length() : Number
      {
         return _lengthSamples / 44100;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            stopImmediately();
            _SafeStr_5352 = null;
            _samples = null;
            _SafeStr_5125 = null;
            _SafeStr_4546 = null;
            _sound = null;
            _disposed = true;
         }
      }
      
      public function prepare() : Boolean
      {
         if(!_SafeStr_6382)
         {
            _SafeCls_51.log("Cannot start trax playback until samples ready!");
            return false;
         }
         if(!_SafeStr_6641)
         {
            if(_SafeStr_5352 != null)
            {
               _useCutMode = false;
               if(_SafeStr_5352.hasMetaData)
               {
                  _useCutMode = _SafeStr_5352.metaCutMode;
               }
               if(_useCutMode)
               {
                  if(!prepareSequence())
                  {
                     _SafeCls_51.log("Cannot start playback, prepare sequence failed!");
                     return false;
                  }
               }
               else if(!prepareLegacySequence())
               {
                  _SafeCls_51.log("Cannot start playback, prepare legacy sequence failed!");
                  return false;
               }
            }
         }
         return true;
      }
      
      private function prepareLegacySequence() : Boolean
      {
         var _loc8_:int = 0;
         var _loc3_:_SafeCls_481 = null;
         var _loc7_:TraxChannel = null;
         var _loc4_:* = 0;
         var _loc2_:* = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:TraxSample = null;
         var _loc11_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         if(_SafeStr_5125 == null)
         {
            return false;
         }
         var _loc1_:uint = uint(getTimer());
         _loc8_ = 0;
         while(_loc8_ < _SafeStr_5352.channels.length)
         {
            _loc3_ = new _SafeCls_481();
            _loc7_ = _SafeStr_5352.channels[_loc8_] as TraxChannel;
            _loc4_ = 0;
            _loc2_ = 0;
            _loc9_ = 0;
            while(_loc9_ < _loc7_.itemCount)
            {
               _loc5_ = _loc7_.getItem(_loc9_).id;
               _loc12_ = _samples.getValue(_loc5_) as TraxSample;
               _loc12_.setUsageFromSong(_SafeStr_8191,_loc1_);
               if(_loc12_ == null)
               {
                  _SafeCls_51.log("Error in prepareLegacySequence(), sample was null!");
                  return false;
               }
               _loc11_ = getSampleBars(_loc12_.length);
               _loc6_ = _loc7_.getItem(_loc9_).length / _loc11_;
               _loc10_ = 0;
               while(_loc10_ < _loc6_)
               {
                  if(_loc5_ != 0)
                  {
                     _loc3_.add(_loc4_,_loc12_);
                  }
                  _loc2_ += _loc11_;
                  _loc4_ = uint(_loc2_ * 88000);
                  _loc10_++;
               }
               if(_lengthSamples < _loc4_)
               {
                  _lengthSamples = _loc4_;
               }
               _loc9_++;
            }
            _SafeStr_5125.push(_loc3_);
            _loc8_++;
         }
         _SafeStr_6641 = true;
         return true;
      }
      
      private function prepareSequence() : Boolean
      {
         var _loc6_:int = 0;
         var _loc12_:_SafeCls_481 = null;
         var _loc5_:TraxChannel = null;
         var _loc2_:* = 0;
         var _loc11_:* = 0;
         var _loc13_:Boolean = false;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:TraxSample = null;
         var _loc3_:int = 0;
         var _loc14_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:int = 0;
         if(_SafeStr_5125 == null)
         {
            return false;
         }
         var _loc10_:uint = uint(getTimer());
         _loc6_ = 0;
         while(_loc6_ < _SafeStr_5352.channels.length)
         {
            _loc12_ = new _SafeCls_481();
            _loc5_ = _SafeStr_5352.channels[_loc6_] as TraxChannel;
            _loc2_ = 0;
            _loc11_ = 0;
            _loc13_ = false;
            _loc7_ = 0;
            while(_loc7_ < _loc5_.itemCount)
            {
               _loc4_ = _loc5_.getItem(_loc7_).id;
               _loc9_ = _samples.getValue(_loc4_) as TraxSample;
               _loc9_.setUsageFromSong(_SafeStr_8191,_loc10_);
               if(_loc9_ == null)
               {
                  _SafeCls_51.log("Error in prepareSequence(), sample was null!");
                  return false;
               }
               _loc3_ = _loc11_;
               _loc14_ = _loc2_;
               _loc8_ = getSampleBars(_loc9_.length);
               _loc1_ = _loc5_.getItem(_loc7_).length;
               while(_loc3_ < _loc11_ + _loc1_)
               {
                  if(_loc4_ != 0 || _loc13_)
                  {
                     _loc12_.add(_loc14_,_loc9_);
                     _loc13_ = false;
                  }
                  _loc3_ += _loc8_;
                  _loc14_ = _loc3_ * 88000;
                  if(_loc3_ > _loc11_ + _loc1_)
                  {
                     _loc13_ = true;
                  }
               }
               _loc11_ += _loc5_.getItem(_loc7_).length;
               _loc2_ = uint(_loc11_ * 88000);
               if(_lengthSamples < _loc2_)
               {
                  _lengthSamples = _loc2_;
               }
               _loc7_++;
            }
            _SafeStr_5125.push(_loc12_);
            _loc6_++;
         }
         _SafeStr_6641 = true;
         return true;
      }
      
      public function play(param1:Number = 0) : Boolean
      {
         if(!prepare())
         {
            return false;
         }
         removeFadeoutStopTimer();
         if(_SafeStr_5306 != null)
         {
            stopImmediately();
         }
         if(_fadeInLengthSamples > 0)
         {
            _SafeStr_5689 = true;
            _SafeStr_5884 = 0;
         }
         _SafeStr_5503 = false;
         _SafeStr_5064 = 0;
         _SafeStr_5611 = false;
         _sound.addEventListener("sampleData",onSampleData);
         _playLengthSamples = param1 * 44100;
         _SafeStr_6450 = 0;
         _SafeStr_8233 = 0;
         _SafeStr_5306 = _sound.play();
         volume = _volume;
         return true;
      }
      
      public function render(param1:SampleDataEvent) : Boolean
      {
         if(!prepare())
         {
            return false;
         }
         while(!_SafeStr_5611)
         {
            onSampleData(param1);
         }
         return true;
      }
      
      public function stop() : Boolean
      {
         if(_fadeOutLengthSamples > 0 && !_SafeStr_5611)
         {
            stopWithFadeout();
         }
         else
         {
            playingComplete();
         }
         return true;
      }
      
      private function stopImmediately() : void
      {
         removeStopTimer();
         if(_SafeStr_5306 != null)
         {
            _SafeStr_5306.stop();
            _SafeStr_5306 = null;
         }
         if(_sound != null)
         {
            _sound.removeEventListener("sampleData",onSampleData);
         }
      }
      
      private function stopWithFadeout() : void
      {
         if(_SafeStr_5865 == null)
         {
            _SafeStr_5503 = true;
            _SafeStr_5064 = 0;
            _SafeStr_5865 = new Timer(_SafeStr_8591 + _fadeOutLengthSamples / (44100 / 1000),1);
            _SafeStr_5865.start();
            _SafeStr_5865.addEventListener("timerComplete",onFadeOutComplete);
         }
      }
      
      private function getSampleBars(param1:uint) : int
      {
         var _loc2_:Number = param1 / 88200;
         if(_useCutMode)
         {
            return Math.round(_loc2_);
         }
         return Math.floor(_loc2_ + 0.875);
      }
      
      private function getChannelSequenceOffsets() : Array
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:_SafeCls_481 = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         if(_SafeStr_5125 != null)
         {
            _loc1_ = int(_SafeStr_5125.length);
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               _loc5_ = _SafeStr_5125[_loc3_];
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length && _loc5_.getKey(_loc4_) < _SafeStr_4892)
               {
                  _loc4_++;
               }
               _loc2_.push(_loc4_ - 1);
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      private function mixChannelsIntoBuffer() : void
      {
         var _loc6_:int = 0;
         var _loc7_:_SafeCls_481 = null;
         var _loc14_:int = 0;
         var _loc8_:TraxSample = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         if(_SafeStr_5125 == null)
         {
            return;
         }
         var _loc4_:Array = getChannelSequenceOffsets();
         var _loc1_:int = int(_SafeStr_5125.length);
         var _loc12_:TraxChannelSample = null;
         _loc6_ = _loc1_ - 1;
         while(_loc6_ >= 0)
         {
            _loc7_ = _SafeStr_5125[_loc6_];
            _loc14_ = int(_loc4_[_loc6_]);
            _loc8_ = _loc7_.getWithIndex(_loc14_);
            if(_loc8_ == null)
            {
               _loc12_ = null;
            }
            else
            {
               _loc2_ = _loc7_.getKey(_loc14_);
               _loc5_ = _SafeStr_4892 - _loc2_;
               if(_loc8_.id == 0 || _loc5_ < 0)
               {
                  _loc12_ = null;
               }
               else
               {
                  _loc12_ = new TraxChannelSample(_loc8_,_loc5_);
               }
            }
            _loc13_ = 8192;
            if(_lengthSamples - _SafeStr_4892 < _loc13_)
            {
               _loc13_ = _lengthSamples - _SafeStr_4892;
            }
            _loc11_ = 0;
            while(_loc11_ < _loc13_)
            {
               _loc3_ = _loc13_;
               if(_loc14_ < _loc7_.length - 1)
               {
                  _loc10_ = _loc7_.getKey(_loc14_ + 1);
                  if(_loc13_ + _SafeStr_4892 >= _loc10_)
                  {
                     _loc3_ = _loc10_ - _SafeStr_4892;
                  }
               }
               if(_loc3_ > _loc13_ - _loc11_)
               {
                  _loc3_ = _loc13_ - _loc11_;
               }
               if(_loc6_ == _loc1_ - 1)
               {
                  if(_loc12_ != null)
                  {
                     _loc12_.setSample(MIXING_BUFFER,_loc11_,_loc3_);
                     _loc11_ += _loc3_;
                  }
                  else
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc3_)
                     {
                        MIXING_BUFFER[_loc11_++] = 0;
                        _loc9_++;
                     }
                  }
               }
               else
               {
                  if(_loc12_ != null)
                  {
                     _loc12_.addSample(MIXING_BUFFER,_loc11_,_loc3_);
                  }
                  _loc11_ += _loc3_;
               }
               if(_loc11_ < _loc13_)
               {
                  _loc8_ = _loc7_.getWithIndex(++_loc14_);
                  if(_loc8_ == null || _loc8_.id == 0)
                  {
                     _loc12_ = null;
                  }
                  else
                  {
                     _loc12_ = new TraxChannelSample(_loc8_,0);
                  }
               }
            }
            _loc6_--;
         }
      }
      
      private function checkSongFinishing() : void
      {
         var _loc1_:int = int(_lengthSamples < _playLengthSamples ? _lengthSamples : (_playLengthSamples > 0 ? _playLengthSamples : _lengthSamples));
         if(_SafeStr_4892 > _loc1_ + _SafeStr_8591 * (44100 / 1000) && !_SafeStr_5611)
         {
            _SafeStr_5611 = true;
            if(_SafeStr_5387 != null)
            {
               _SafeStr_5387.reset();
               _SafeStr_5387.removeEventListener("timerComplete",onPlayingComplete);
            }
            _SafeStr_5387 = new Timer(2,1);
            _SafeStr_5387.start();
            _SafeStr_5387.addEventListener("timerComplete",onPlayingComplete);
         }
         else if(_SafeStr_4892 > _loc1_ - _fadeOutLengthSamples && !_SafeStr_5503)
         {
            _SafeStr_5689 = false;
            _SafeStr_5503 = true;
            _SafeStr_5064 = 0;
         }
      }
      
      private function onSampleData(param1:SampleDataEvent) : void
      {
         if(param1.position > _SafeStr_6450)
         {
            _SafeStr_8233 = _SafeStr_8233 + 1;
            _SafeCls_51.log("Audio buffer under run...");
            _SafeStr_6450 = param1.position;
         }
         if(volume > 0)
         {
            mixChannelsIntoBuffer();
         }
         var _loc2_:int = 8192;
         if(_lengthSamples - _SafeStr_4892 < _loc2_)
         {
            _loc2_ = _lengthSamples - _SafeStr_4892;
            if(_loc2_ < 0)
            {
               _loc2_ = 0;
            }
         }
         if(volume <= 0)
         {
            _loc2_ = 0;
         }
         writeAudioToOutputStream(param1.data,_loc2_);
         _SafeStr_4892 += 8192;
         _SafeStr_6450 += 8192;
         if(_SafeStr_5306 != null)
         {
            _SafeStr_8591 = param1.position / 44100 * 1000 - _SafeStr_5306.position;
         }
         checkSongFinishing();
      }
      
      private function writeAudioToOutputStream(param1:ByteArray, param2:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         if(param2 > 0)
         {
            if(!_SafeStr_5689 && !_SafeStr_5503)
            {
               writeMixingBufferToOutputStream(param1,param2);
            }
            else
            {
               if(_SafeStr_5689)
               {
                  _loc3_ = 1 / _fadeInLengthSamples;
                  _loc4_ = _SafeStr_5884 / _fadeInLengthSamples;
                  _SafeStr_5884 += 8192;
                  if(_SafeStr_5884 > _fadeInLengthSamples)
                  {
                     _SafeStr_5689 = false;
                  }
               }
               else if(_SafeStr_5503)
               {
                  _loc3_ = -1 / _fadeOutLengthSamples;
                  _loc4_ = 1 - _SafeStr_5064 / _fadeOutLengthSamples;
                  _SafeStr_5064 += 8192;
                  if(_SafeStr_5064 > _fadeOutLengthSamples)
                  {
                     _SafeStr_5064 = _fadeOutLengthSamples;
                  }
               }
               writeMixingBufferToOutputStreamWithFade(param1,param2,_loc4_,_loc3_);
            }
         }
         var _loc5_:Number = 0;
         _loc6_ = param2;
         while(_loc6_ < 8192)
         {
            param1.writeFloat(_loc5_);
            param1.writeFloat(_loc5_);
            _loc6_++;
         }
      }
      
      private function writeMixingBufferToOutputStream(param1:ByteArray, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            _loc4_ = MIXING_BUFFER[_loc3_] * 0.000030517578125;
            param1.writeFloat(_loc4_);
            param1.writeFloat(_loc4_);
            _loc3_++;
         }
      }
      
      private function writeMixingBufferToOutputStreamWithFade(param1:ByteArray, param2:int, param3:Number, param4:Number) : void
      {
         var _loc6_:Number = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            if(param3 < 0 || param3 > 1)
            {
               break;
            }
            _loc6_ = MIXING_BUFFER[_loc5_] * 0.000030517578125 * param3;
            param3 += param4;
            param1.writeFloat(_loc6_);
            param1.writeFloat(_loc6_);
            _loc5_++;
         }
         if(param3 < 0)
         {
            while(_loc5_ < param2)
            {
               param1.writeFloat(0);
               param1.writeFloat(0);
               _loc5_++;
            }
         }
         else if(param3 > 1)
         {
            while(_loc5_ < param2)
            {
               _loc6_ = MIXING_BUFFER[_loc5_] * 0.000030517578125;
               param3 += param4;
               param1.writeFloat(_loc6_);
               param1.writeFloat(_loc6_);
               _loc5_++;
            }
         }
      }
      
      private function onPlayingComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_5611)
         {
            playingComplete();
         }
      }
      
      private function onFadeOutComplete(param1:TimerEvent) : void
      {
         removeFadeoutStopTimer();
         playingComplete();
      }
      
      private function playingComplete() : void
      {
         stopImmediately();
         _SafeStr_4546.dispatchEvent(new SoundCompleteEvent("SCE_TRAX_SONG_COMPLETE",_SafeStr_8191));
      }
      
      private function removeFadeoutStopTimer() : void
      {
         if(_SafeStr_5865 != null)
         {
            _SafeStr_5865.removeEventListener("timerComplete",onFadeOutComplete);
            _SafeStr_5865.reset();
            _SafeStr_5865 = null;
         }
      }
      
      private function removeStopTimer() : void
      {
         if(_SafeStr_5387 != null)
         {
            _SafeStr_5387.reset();
            _SafeStr_5387.removeEventListener("timerComplete",onPlayingComplete);
            _SafeStr_5387 = null;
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
 * @identifier _SafeCls_2097 = "_-dw"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4892 = "_-RM"
 * @identifier _SafeStr_5064 = "_-E2T"
 * @identifier _SafeStr_5125 = "_-u1L"
 * @identifier _SafeStr_5306 = "_-52Y"
 * @identifier _SafeStr_5352 = "_-xV"
 * @identifier _SafeStr_5387 = "_-l1T"
 * @identifier _SafeStr_5503 = "_-219"
 * @identifier _SafeStr_5611 = "_-Mt"
 * @identifier _SafeStr_5689 = "_-Zr"
 * @identifier _SafeStr_5865 = "_-q1I"
 * @identifier _SafeStr_5884 = "_-Yy"
 * @identifier _SafeStr_6382 = "_-52V"
 * @identifier _SafeStr_6450 = "_-j1d"
 * @identifier _SafeStr_6641 = "_-j1K"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_8233 = "_-d1R"
 * @identifier _SafeStr_8591 = "_-JV"
 */
