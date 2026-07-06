package com.sulake.habbo.catalog.collectibles.renderer.model
{
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4507;
   
   public class CollectionItemWrapper implements IRenderableCollectibleItem
   {
      
      private var _SafeStr_6432:_SafeCls_4507;
      
      public function CollectionItemWrapper(param1:_SafeCls_4507)
      {
         super();
         _SafeStr_6432 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_6432.productTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_6432.itemTypeId;
      }
      
      public function get extraData() : String
      {
         return "";
      }
      
      public function get amount() : int
      {
         return _SafeStr_6432.amount;
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_6432.petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_6432.figureSetIds;
      }
      
      public function get collectionItem() : _SafeCls_4507
      {
         return _SafeStr_6432;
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
 * @identifier _SafeCls_4507 = "_-LA"
 * @identifier _SafeStr_6432 = "_-M1V"
 */
