package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_2726._SafeCls_3102;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RenderableTradeNftItem implements IProductDisplayInfo
   {
      
      private var _SafeStr_4718:_SafeCls_3102;
      
      public function RenderableTradeNftItem(param1:_SafeCls_3102)
      {
         super();
         _SafeStr_4718 = param1;
      }
      
      public function get item() : _SafeCls_3102
      {
         return _SafeStr_4718;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_4718.productTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_4718.itemTypeId;
      }
      
      public function get extraData() : String
      {
         return "";
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_4718.petFigureString;
      }
      
      public function get botFigureString() : String
      {
         return "";
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_4718.figureSetIds;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafeStr_4718 = "_-1J"
 */
