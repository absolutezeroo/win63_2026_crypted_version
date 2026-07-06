package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetSelectOutfitMessage extends RoomWidgetMessage
   {
      
      public static const SELECT_OUTFIT:String = "select_outfit";
      
      private var _SafeStr_9821:int;
      
      public function RoomWidgetSelectOutfitMessage(param1:int)
      {
         super("select_outfit");
         _SafeStr_9821 = param1;
      }
      
      public function get outfitId() : int
      {
         return _SafeStr_9821;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9821 = "_-r4"
 */
