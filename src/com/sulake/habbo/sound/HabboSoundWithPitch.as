package com.sulake.habbo.sound
{
   import com.sulake.core.runtime._SafeCls_64;
   import flash.media.Sound;
   import flash.media.SoundTransform;
   import flash.utils.ByteArray;
   
   public class HabboSoundWithPitch extends HabboSoundBase implements _SafeCls_64
   {
      
      private const SILENCE_MS:uint = 50;
      
      private const FADEIN_MS:uint = 175;
      
      private var _SafeStr_6744:Number;
      
      private var _SafeStr_7170:Sound;
      
      private var _loadedSamples:ByteArray;
      
      private var _numSamples:int;
      
      private var _SafeStr_7614:uint = 0;
      
      private var _SafeStr_7698:uint = 0;
      
      private var _SafeStr_7838:Boolean = false;
      
      public function HabboSoundWithPitch(param1:Sound, param2:Number = 1)
      {
         super(param1);
         _SafeStr_6744 = param2;
         _SafeStr_7170 = new Sound();
         extractMonoSamples();
         setPitch(_SafeStr_6744);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7170 = null;
         if(_loadedSamples != null)
         {
            _loadedSamples.clear();
            _loadedSamples = null;
         }
      }
      
      override public function play(param1:Number = 0) : Boolean
      {
         stop();
         _SafeStr_7698 = _SafeStr_7614;
         _SafeStr_7838 = false;
         setComplete(false);
         setSoundChannel(_SafeStr_7170.play(0,0,new SoundTransform(0)));
         return true;
      }
      
      override public function stop() : Boolean
      {
         if(getSoundChannel() != null)
         {
            getSoundChannel().stop();
         }
         return true;
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_7614 += param1;
         var _loc2_:uint = _SafeStr_7614 - _SafeStr_7698;
         if(_SafeStr_7698 > 0 && _loc2_ < 50)
         {
            setChannelVolume(0);
         }
         else if(_SafeStr_7698 > 0 && _loc2_ >= 50 && _loc2_ < 175)
         {
            setChannelVolume(volume * (_loc2_ / 175));
         }
         else if(!_SafeStr_7838)
         {
            setChannelVolume(volume);
            _SafeStr_7838 = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _loadedSamples == null;
      }
      
      public function setPitch(param1:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:int = 0;
         _SafeStr_6744 = param1;
         var _loc6_:ByteArray = new ByteArray();
         var _loc3_:uint = uint(int(_loadedSamples.length / 4 * _SafeStr_6744));
         var _loc2_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_ && int(_loc2_) * 4 < _loadedSamples.length)
         {
            _loadedSamples.position = int(_loc2_) * 4;
            _loc5_ = _loadedSamples.readFloat();
            _loc6_.writeFloat(_loc5_);
            _loc6_.writeFloat(_loc5_);
            _loc2_ += _SafeStr_6744;
            _loc4_++;
         }
         _loc6_.position = 0;
         _SafeStr_7170.loadPCMFromByteArray(_loc6_,_loc6_.length / 8,"float");
      }
      
      private function extractMonoSamples() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc1_:ByteArray = new ByteArray();
         _soundObject.extract(_loc1_,int(_soundObject.length * 44.1),0);
         _loadedSamples = new ByteArray();
         _numSamples = _loc1_.length / 8;
         _loc1_.position = 0;
         _loc2_ = 0;
         while(_loc2_ < _numSamples)
         {
            _loc3_ = _loc1_.readFloat();
            _loc1_.readFloat();
            _loadedSamples.writeFloat(_loc3_);
            _loc2_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeStr_6744 = "_-w1f"
 * @identifier _SafeStr_7170 = "_-9L"
 * @identifier _SafeStr_7614 = "_-jZ"
 * @identifier _SafeStr_7698 = "_-GW"
 * @identifier _SafeStr_7838 = "_-v1y"
 */
