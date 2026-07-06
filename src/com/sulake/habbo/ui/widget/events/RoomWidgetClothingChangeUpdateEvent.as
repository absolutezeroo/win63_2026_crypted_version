package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetClothingChangeUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const SHOW_GENDER_SELECTION:String = "RWCCUE_SHOW_GENDER_SELECTION";
      
      public static const SHOW_CLOTHING_EDITOR:String = "RWCCUE_SHOW_CLOTHING_EDITOR";
      
      private var _SafeStr_4841:int = -1;
      
      private var _SafeStr_8829:int = -1;
      
      private var _SafeStr_6722:int = -1;
      
      public function RoomWidgetClothingChangeUpdateEvent(param1:String, param2:int = 0, param3:int = 0, param4:int = 0, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_4841 = param2;
         _SafeStr_8829 = param3;
         _SafeStr_6722 = param4;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get objectCategory() : int
      {
         return _SafeStr_8829;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_8829 = "_-r1z"
 */
