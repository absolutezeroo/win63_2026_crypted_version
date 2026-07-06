package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils._SafeCls_4213;
   
   public class ChestItemGridOverlayWidget implements _SafeCls_3112
   {
      
      public static const TYPE:String = "chest_overlay_grid";
      
      public static const COLOR_SILVER:String = "silver";
      
      public static const COLOR_GOLD:String = "gold";
      
      public static const COLOR_BROWN:String = "brown";
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_8470:int;
      
      private var _color:String;
      
      public function ChestItemGridOverlayWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _SafeCls_1828(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("chest_overlay_griditem_xml").content)));
         _SafeStr_4738.rootWindow = _SafeStr_4667;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function set contentsCount(param1:int) : void
      {
         _SafeStr_8470 = param1;
         var _loc2_:_SafeCls_2133 = _SafeCls_2133(_SafeStr_4667.findChildByName("chest_plaque_number_bitmap"));
         _loc2_.bitmap = _SafeCls_4213.createBitmap(_windowManager.assets,_SafeStr_8470,_loc2_.width,_loc2_.height);
      }
      
      public function get contentsCount() : int
      {
         return _SafeStr_8470;
      }
      
      public function set color(param1:String) : void
      {
         _color = param1;
         IStaticBitmapWrapperWindow(_SafeStr_4667.findChildByName("chest_plaque_bitmap")).assetUri = "chest_overlay_" + param1 + "_plaque";
      }
      
      public function get color() : String
      {
         return _color;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3112 = "_-027"
 * @identifier _SafeCls_4213 = "_-oU"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_8470 = "_-9f"
 */
