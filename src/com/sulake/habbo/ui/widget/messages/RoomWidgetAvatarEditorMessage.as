package com.sulake.habbo.ui.widget.messages
{
   import com.sulake.core.window._SafeCls_1828;
   
   public class RoomWidgetAvatarEditorMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10841:String = "RWCM_OPEN_AVATAR_EDITOR";
      
      public static const WIDGET_MESSAGE_GET_WARDROBE:String = "RWCM_GET_WARDROBE";
      
      public static const _SafeStr_10939:String = "RWAEM_AVATAR_EDITOR_VIEW_DISPOSED";
      
      private var _context:_SafeCls_1828;
      
      public function RoomWidgetAvatarEditorMessage(param1:String, param2:_SafeCls_1828 = null)
      {
         super(param1);
         _context = param2;
      }
      
      public function get context() : _SafeCls_1828
      {
         return _context;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_10841 = "_-C1f"
 * @identifier _SafeStr_10939 = "_-41A"
 */
