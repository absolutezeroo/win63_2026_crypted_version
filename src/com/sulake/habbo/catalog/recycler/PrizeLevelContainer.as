package com.sulake.habbo.catalog.recycler
{
   import _SafePkg_2005.PrizeLevelMessageData;
   import _SafePkg_2005.PrizeMessageData;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   
   public class PrizeLevelContainer
   {
      
      private var _SafeStr_7518:int;
      
      private var _prizes:Array;
      
      private var _SafeStr_9036:int;
      
      public function PrizeLevelContainer(param1:PrizeLevelMessageData, param2:HabboCatalog)
      {
         var _loc4_:int = 0;
         var _loc3_:PrizeMessageData = null;
         var _loc6_:PrizeContainer = null;
         var _loc5_:_SafeCls_2302 = null;
         super();
         _SafeStr_7518 = param1.prizeLevelId;
         _SafeStr_9036 = param1.probabilityDenominator;
         _prizes = [];
         _loc4_ = 0;
         while(_loc4_ < param1.prizes.length)
         {
            _loc3_ = param1.prizes[_loc4_];
            if(_loc3_.isDeal)
            {
               _loc6_ = new DealPrizeContainer(_loc3_.subProducts,_SafeStr_7518,param2);
            }
            else
            {
               _loc5_ = param2.getFurnitureData(_loc3_.productItemTypeId,_loc3_.productItemType);
               _loc6_ = new PrizeContainer(_loc3_.productItemType,_loc3_.productItemTypeId,_loc5_,_SafeStr_7518,param2);
            }
            _prizes.push(_loc6_);
            _loc4_++;
         }
      }
      
      public function get prizeLevelId() : int
      {
         return _SafeStr_7518;
      }
      
      public function get prizes() : Array
      {
         return _prizes;
      }
      
      public function get probabilityDenominator() : int
      {
         return _SafeStr_9036;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafeStr_7518 = "_-c12"
 * @identifier _SafeStr_9036 = "_-ZK"
 */
