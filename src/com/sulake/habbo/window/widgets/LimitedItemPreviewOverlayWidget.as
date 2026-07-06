package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils._SafeCls_4213;
   
   public class LimitedItemPreviewOverlayWidget implements ILimitedItemPreviewOverlayWidget
   {
      
      public static const TYPE:String = "limited_item_overlay_preview";
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _serialNumber:int;
      
      private var _SafeStr_9235:int;
      
      public function LimitedItemPreviewOverlayWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _SafeCls_1828(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("unique_item_overlay_preview_xml").content)));
         _SafeStr_4738.rootWindow = _SafeStr_4667;
      }
      
      public function set serialNumber(param1:int) : void
      {
         _serialNumber = param1;
         var _loc2_:_SafeCls_2133 = _SafeCls_2133(_SafeStr_4667.findChildByName("unique_item_serial_number_bitmap"));
         _loc2_.bitmap = _SafeCls_4213.createBitmap(_windowManager.assets,serialNumber,_loc2_.width,_loc2_.height);
      }
      
      public function set seriesSize(param1:int) : void
      {
         _SafeStr_9235 = param1;
         var _loc2_:_SafeCls_2133 = _SafeCls_2133(_SafeStr_4667.findChildByName("unique_item_edition_size_bitmap"));
         _loc2_.bitmap = _SafeCls_4213.createBitmap(_windowManager.assets,param1,_loc2_.width,_loc2_.height);
      }
      
      public function get serialNumber() : int
      {
         return _serialNumber;
      }
      
      public function get seriesSize() : int
      {
         return _SafeStr_9235;
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4667 == null;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_4213 = "_-oU"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_9235 = "_-O1C"
 */
