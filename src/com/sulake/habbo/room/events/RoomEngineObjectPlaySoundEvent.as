package com.sulake.habbo.room.events
{
   public class RoomEngineObjectPlaySoundEvent extends RoomEngineObjectEvent
   {
      
      public static const PLAY_SOUND:String = "REPSE_PLAY_SOUND";
      
      public static const PLAY_SOUND_AT_PITCH:String = "REPSE_PLAY_SOUND_AT_PITCH";
      
      private var _SafeStr_8849:String;
      
      private var _SafeStr_6744:Number;
      
      public function RoomEngineObjectPlaySoundEvent(param1:String, param2:int, param3:int, param4:int, param5:String, param6:Number = 1, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param3,param4);
         _SafeStr_8849 = param5;
         _SafeStr_6744 = param6;
      }
      
      public function get soundId() : String
      {
         return _SafeStr_8849;
      }
      
      public function get pitch() : Number
      {
         return _SafeStr_6744;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6744 = "_-w1f"
 * @identifier _SafeStr_8849 = "_-P1q"
 */
