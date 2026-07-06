package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionDimmerPresetsEvent extends RoomSessionEvent
   {
      
      public static const ROOM_DIMMER_PRESETS:String = "RSDPE_PRESETS";
      
      private var _SafeStr_8834:int = 0;
      
      private var _SafeStr_5957:Array = [];
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_6008:Boolean;
      
      public function RoomSessionDimmerPresetsEvent(param1:String, param2:IRoomSession, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get selectedPresetId() : int
      {
         return _SafeStr_8834;
      }
      
      public function get presetCount() : int
      {
         return _SafeStr_5957.length;
      }
      
      public function set selectedPresetId(param1:int) : void
      {
         _SafeStr_8834 = param1;
      }
      
      public function get itemId() : int
      {
         return _SafeStr_7108;
      }
      
      public function set itemId(param1:int) : void
      {
         _SafeStr_7108 = param1;
      }
      
      public function get isOn() : Boolean
      {
         return _SafeStr_6008;
      }
      
      public function set isOn(param1:Boolean) : void
      {
         _SafeStr_6008 = param1;
      }
      
      public function storePreset(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:RoomSessionDimmerPresetsEventPresetItem = new RoomSessionDimmerPresetsEventPresetItem(param1,param2,param3,param4);
         _SafeStr_5957[param1 - 1] = _loc5_;
      }
      
      public function getPreset(param1:int) : RoomSessionDimmerPresetsEventPresetItem
      {
         if(param1 < 0 || param1 >= _SafeStr_5957.count)
         {
            return null;
         }
         return _SafeStr_5957[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5957 = "_-C2R"
 * @identifier _SafeStr_6008 = "_-D1n"
 * @identifier _SafeStr_7108 = "_-Q9"
 * @identifier _SafeStr_8834 = "_-H2m"
 */
