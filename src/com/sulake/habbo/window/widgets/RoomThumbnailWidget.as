package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class RoomThumbnailWidget implements IRoomThumbnailWidget
   {
      
      public static const TYPE:String = "room_thumbnail";
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      public function RoomThumbnailWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("room_thumbnail_xml").content as XML) as _SafeCls_1828;
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      public function reset() : void
      {
      }
      
      public function set flatId(param1:int) : void
      {
      }
      
      public function get properties() : Array
      {
         return null;
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get iterator() : IIterator
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 */
