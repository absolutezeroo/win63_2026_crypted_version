package com.sulake.habbo.sound.music
{
   import _SafePkg_2389._SafeCls_2388;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_2097;
   
   public class SongDataEntry extends _SafeCls_2388 implements ISongInfo
   {
      
      private var _soundObject:_SafeCls_2097 = null;
      
      private var _SafeStr_8216:String = "";
      
      private var _SafeStr_9534:int = -1;
      
      public function SongDataEntry(param1:int, param2:int, param3:String, param4:String, param5:_SafeCls_2097)
      {
         _soundObject = param5;
         super(param1,param2,param3,param4);
      }
      
      override public function get id() : int
      {
         return _SafeStr_8191;
      }
      
      override public function get length() : int
      {
         return _SafeStr_8572;
      }
      
      override public function get name() : String
      {
         return _songName;
      }
      
      override public function get creator() : String
      {
         return _SafeStr_8658;
      }
      
      public function get loaded() : Boolean
      {
         return _soundObject?.ready;
      }
      
      public function get soundObject() : _SafeCls_2097
      {
         return _soundObject;
      }
      
      public function get songData() : String
      {
         return _SafeStr_8216;
      }
      
      public function get diskId() : int
      {
         return _SafeStr_9534;
      }
      
      public function set soundObject(param1:_SafeCls_2097) : void
      {
         _soundObject = param1;
      }
      
      public function set songData(param1:String) : void
      {
         _SafeStr_8216 = param1;
      }
      
      public function set diskId(param1:int) : void
      {
         _SafeStr_9534 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2097 = "_-dw"
 * @identifier _SafeCls_2388 = "_-nb"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_8216 = "_-W2e"
 * @identifier _SafeStr_8572 = "_-I2p"
 * @identifier _SafeStr_8658 = "_-Q28"
 * @identifier _SafeStr_9534 = "_-nw"
 */
