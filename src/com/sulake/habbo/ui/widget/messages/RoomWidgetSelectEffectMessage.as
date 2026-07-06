package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetSelectEffectMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_11133:String = "RWCM_MESSAGE_SELECT_EFFECT";
      
      public static const _SafeStr_11607:String = "RWCM_MESSAGE_UNSELECT_EFFECT";
      
      public static const _SafeStr_11526:String = "RWCM_MESSAGE_UNSELECT_ALL_EFFECTS";
      
      private var _SafeStr_5773:int;
      
      public function RoomWidgetSelectEffectMessage(param1:String, param2:int = -1)
      {
         super(param1);
         _SafeStr_5773 = param2;
      }
      
      public function get effectType() : int
      {
         return _SafeStr_5773;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5773 = "_-Jn"
 * @identifier _SafeStr_11133 = "_-p15"
 * @identifier _SafeStr_11526 = "_-aK"
 * @identifier _SafeStr_11607 = "_-02M"
 */
