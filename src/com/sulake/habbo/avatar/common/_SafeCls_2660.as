package com.sulake.habbo.avatar.common
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.inventory._SafeCls_588;
   
   public interface _SafeCls_2660
   {
      
      function dispose() : void;
      
      function reset() : void;
      
      function get controller() : HabboAvatarEditor;
      
      function getWindowContainer() : _SafeCls_1728;
      
      function switchCategory(param1:String = "") : void;
      
      function getCategoryData(param1:String) : CategoryData;
      
      function selectPart(param1:String, param2:int) : void;
      
      function selectColor(param1:String, param2:int, param3:int) : void;
      
      function hasClubItemsOverLevel(param1:int) : Boolean;
      
      function hasInvalidSellableItems(param1:_SafeCls_588) : Boolean;
      
      function stripClubItemsOverLevel(param1:int) : Boolean;
      
      function stripInvalidSellableItems() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2660 = "_-Y1i"
 */
