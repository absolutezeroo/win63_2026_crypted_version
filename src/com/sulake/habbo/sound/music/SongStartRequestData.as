package com.sulake.habbo.sound.music
{
   import flash.utils.getTimer;
   
   public class SongStartRequestData
   {
      
      private var _SafeStr_8191:int;
      
      private var _SafeStr_8769:Number;
      
      private var _playLength:Number;
      
      private var _playRequestTime:int;
      
      private var _SafeStr_9047:Number;
      
      private var _SafeStr_9601:Number;
      
      public function SongStartRequestData(param1:int, param2:Number, param3:Number, param4:Number = 2, param5:Number = 1)
      {
         super();
         _SafeStr_8191 = param1;
         _SafeStr_8769 = param2;
         _playLength = param3;
         _SafeStr_9047 = param4;
         _SafeStr_9601 = param5;
         _playRequestTime = getTimer();
      }
      
      public function get songId() : int
      {
         return _SafeStr_8191;
      }
      
      public function get startPos() : Number
      {
         if(_SafeStr_8769 < 0)
         {
            return 0;
         }
         return _SafeStr_8769 + (getTimer() - _playRequestTime) / 1000;
      }
      
      public function get playLength() : Number
      {
         return _playLength;
      }
      
      public function get fadeInSeconds() : Number
      {
         return _SafeStr_9047;
      }
      
      public function get fadeOutSeconds() : Number
      {
         return _SafeStr_9601;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_8769 = "_-L2Q"
 * @identifier _SafeStr_9047 = "_-vw"
 * @identifier _SafeStr_9601 = "_-Z1U"
 */
