package com.sulake.habbo.roomevents.wired_trading.transactions.details.furni_overview
{
   import _SafePkg_3188.ChestItemType;
   import _SafePkg_3188._SafeCls_4229;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.EmptyStuffData;
   
   public class TransactionChestItemWrapper implements _SafeCls_4229
   {
      
      private static const EMPTY_STUFF_DATA:IStuffData = new EmptyStuffData();
      
      private var _SafeStr_4778:ChestItemType;
      
      public function TransactionChestItemWrapper(param1:ChestItemType)
      {
         super();
         _SafeStr_4778 = param1;
      }
      
      public function get type() : ChestItemType
      {
         return _SafeStr_4778;
      }
      
      public function get specialType() : int
      {
         return 1;
      }
      
      public function get stuffData() : IStuffData
      {
         return EMPTY_STUFF_DATA;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4229 = "_-Z2k"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
