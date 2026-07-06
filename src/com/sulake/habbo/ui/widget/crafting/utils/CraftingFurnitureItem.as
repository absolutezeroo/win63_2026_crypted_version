package com.sulake.habbo.ui.widget.crafting.utils
{
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import flash.events.EventDispatcher;
   
   public class CraftingFurnitureItem extends EventDispatcher
   {
      
      private var _recipeCode:String;
      
      private var _productCode:String;
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      private var _SafeStr_6300:Vector.<int>;
      
      private var _SafeStr_7969:Vector.<int>;
      
      public function CraftingFurnitureItem(param1:String, param2:String, param3:_SafeCls_2302)
      {
         super();
         _recipeCode = param1;
         _productCode = param2;
         _SafeStr_5194 = param3;
         _SafeStr_6300 = new Vector.<int>(0);
         _SafeStr_7969 = new Vector.<int>(0);
      }
      
      public function get recipeCode() : String
      {
         return _recipeCode;
      }
      
      public function get furnitureData() : _SafeCls_2302
      {
         return _SafeStr_5194;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_5194 ? _SafeStr_5194.id : -1;
      }
      
      public function get countInInventory() : int
      {
         return _SafeStr_6300 ? _SafeStr_6300.length : 0;
      }
      
      public function set inventoryIds(param1:Vector.<int>) : void
      {
         _SafeStr_6300 = param1;
      }
      
      public function getItemToMixer() : int
      {
         if(countInInventory == 0)
         {
            return 0;
         }
         var _loc1_:int = _SafeStr_6300.shift();
         _SafeStr_7969.push(_loc1_);
         return _loc1_;
      }
      
      public function returnItemToInventory(param1:int) : void
      {
         _SafeStr_6300.push(param1);
         _SafeStr_7969.splice(_SafeStr_7969.indexOf(param1),1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_5194 = "_-pp"
 * @identifier _SafeStr_6300 = "_-jK"
 * @identifier _SafeStr_7969 = "_-g1c"
 */
