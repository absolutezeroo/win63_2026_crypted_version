package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class LimitedItemSupplyLeftOverlayWidget implements ILimitedItemSupplyLeftOverlayWidget
   {
      
      public static const TYPE:String = "limited_item_overlay_supply";
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_8988:int;
      
      private var _SafeStr_9235:int;
      
      public function LimitedItemSupplyLeftOverlayWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _SafeCls_1828(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("unique_item_overlay_supply_xml").content)));
         _SafeStr_4738.rootWindow = _SafeStr_4667;
      }
      
      public function set supplyLeft(param1:int) : void
      {
         _SafeStr_8988 = param1;
         var _loc3_:ITextWindow = _SafeStr_4667.findChildByName("items_left_count") as ITextWindow;
         _loc3_.text = param1.toString();
         _SafeStr_4667.findChildByName("unique_item_sold_out_bitmap").visible = false;
      }
      
      public function get supplyLeft() : int
      {
         return _SafeStr_8988;
      }
      
      public function set serialNumber(param1:int) : void
      {
      }
      
      public function set seriesSize(param1:int) : void
      {
         _SafeStr_9235 = param1;
         var _loc2_:ITextWindow = _SafeStr_4667.findChildByName("items_total_count") as ITextWindow;
         _loc2_.text = param1.toString();
      }
      
      public function get serialNumber() : int
      {
         return 0;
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
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_8988 = "_-bF"
 * @identifier _SafeStr_9235 = "_-O1C"
 */
