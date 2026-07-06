package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetClothingChangeMessage extends RoomWidgetMessage
   {
      
      public static const REQUEST_EDITOR:String = "RWCCM_REQUEST_EDITOR";
      
      private var _SafeStr_4841:int = 0;
      
      private var _SafeStr_8829:int = 0;
      
      private var _SafeStr_6722:int = 0;
      
      private var _SafeStr_4645:String = "";
      
      public function RoomWidgetClothingChangeMessage(param1:String, param2:String, param3:int, param4:int, param5:int)
      {
         super(param1);
         _SafeStr_4645 = param2;
         _SafeStr_4841 = param3;
         _SafeStr_8829 = param4;
         _SafeStr_6722 = param5;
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
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_8829 = "_-r1z"
 */
