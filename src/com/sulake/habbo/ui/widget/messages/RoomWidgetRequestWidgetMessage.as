package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetRequestWidgetMessage extends RoomWidgetMessage
   {
      
      public static const REQUEST_USER_CHOOSER:String = "RWRWM_USER_CHOOSER";
      
      public static const REQUEST_FURNI_CHOOSER:String = "RWRWM_FURNI_CHOOSER";
      
      public static const REQUEST_FURNI_CHOOSER_ADD:String = "RWRWM_FURNI_CHOOSER_ADD";
      
      public static const REQUEST_ME_MENU:String = "RWRWM_ME_MENU";
      
      public static const REQUEST_EFFECTS:String = "RWRWM_EFFECTS";
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4689:int;
      
      public function RoomWidgetRequestWidgetMessage(param1:String, param2:int = 0, param3:int = 0)
      {
         super(param1);
         _SafeStr_4872 = param2;
         _SafeStr_4689 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4872 = "_-fR"
 */
