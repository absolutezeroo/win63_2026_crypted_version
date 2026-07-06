package com.sulake.habbo.catalog.collectibles.renderer.model
{
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2582;
   
   public class BaseItemWrapper implements IRenderableCollectibleItem
   {
      
      private var _SafeStr_6567:_SafeCls_2582;
      
      public function BaseItemWrapper(param1:_SafeCls_2582)
      {
         super();
         _SafeStr_6567 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_6567.productTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_6567.itemTypeId;
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_6567.petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_6567.figureSetIds;
      }
      
      public function get baseItem() : _SafeCls_2582
      {
         return _SafeStr_6567;
      }
      
      public function get amount() : int
      {
         return 0;
      }
      
      public function get extraData() : String
      {
         return "";
      }
      
      public function get botFigureString() : String
      {
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeStr_6567 = "_-31a"
 */
