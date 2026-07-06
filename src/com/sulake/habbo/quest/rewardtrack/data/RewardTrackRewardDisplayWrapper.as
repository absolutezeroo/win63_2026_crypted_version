package com.sulake.habbo.quest.rewardtrack.data
{
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RewardTrackRewardDisplayWrapper implements IProductDisplayInfo
   {
      
      private var _SafeStr_4765:RewardTrackPrize;
      
      public function RewardTrackRewardDisplayWrapper(param1:RewardTrackPrize)
      {
         super();
         _SafeStr_4765 = param1;
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_4765.productItemTypeId;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_4765.rewardTypeId;
      }
      
      public function get extraData() : String
      {
         return "";
      }
      
      public function get petFigureString() : String
      {
         return _SafeStr_4765.extraParams;
      }
      
      public function get botFigureString() : String
      {
         return _SafeStr_4765.extraParams;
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
 * @identifier _SafeStr_4765 = "_-I1m"
 */
