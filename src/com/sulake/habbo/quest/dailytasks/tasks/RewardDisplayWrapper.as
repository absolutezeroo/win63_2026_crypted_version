package com.sulake.habbo.quest.dailytasks.tasks
{
   import _SafePkg_2992._SafeCls_4416;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RewardDisplayWrapper implements IProductDisplayInfo
   {
      
      private var _SafeStr_7259:_SafeCls_4416;
      
      public function RewardDisplayWrapper(param1:_SafeCls_4416)
      {
         super();
         _SafeStr_7259 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_7259.productItemTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_7259.rewardTypeId;
      }
      
      public function get extraData() : String
      {
         return "";
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_7259.extraParams;
      }
      
      public function get botFigureString() : String
      {
         return _SafeStr_7259.extraParams;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return new Vector.<int>();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4416 = "_-Gt"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_7259 = "_-cR"
 */
