package com.sulake.habbo.catalog.collectibles
{
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2582;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RenderableShopNftItem implements IProductDisplayInfo
   {
      
      private var _SafeStr_4718:_SafeCls_2582;
      
      public function RenderableShopNftItem(param1:_SafeCls_2582)
      {
         super();
         _SafeStr_4718 = param1;
      }
      
      public function get item() : _SafeCls_2582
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
      
      public function get extraData() : String
      {
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeStr_4718 = "_-1J"
 */
