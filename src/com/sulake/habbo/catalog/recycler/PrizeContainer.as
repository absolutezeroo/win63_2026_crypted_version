package com.sulake.habbo.catalog.recycler
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   
   public class PrizeContainer extends PrizeGridItem
   {
      
      private var _SafeStr_8257:String;
      
      private var _SafeStr_8575:int;
      
      private var _SafeStr_9202:int;
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      private var _SafeStr_10331:PrizeGridItem;
      
      public function PrizeContainer(param1:String, param2:int, param3:_SafeCls_2302, param4:int, param5:HabboCatalog)
      {
         super(param5);
         _SafeStr_8257 = param1;
         _SafeStr_8575 = param2;
         _SafeStr_5194 = param3;
         _SafeStr_9202 = param4;
      }
      
      public function setIcon(param1:IRoomEngine) : void
      {
         if(param1 == null)
         {
            return;
         }
         initProductIcon(param1,_SafeStr_8257,_SafeStr_8575);
      }
      
      public function get productItemType() : String
      {
         return _SafeStr_8257;
      }
      
      public function get productItemTypeId() : int
      {
         return _SafeStr_8575;
      }
      
      public function get gridItem() : PrizeGridItem
      {
         return _SafeStr_10331;
      }
      
      public function get oddsLevelId() : int
      {
         return _SafeStr_9202;
      }
      
      public function get title() : String
      {
         var _loc1_:_SafeCls_1908 = null;
         if(_SafeStr_5194 == null)
         {
            _loc1_ = null;
            if(_SafeStr_8257 == "chat_style")
            {
               _loc1_ = catalog.getProductData("chat_bubble_" + productItemTypeId);
            }
            return _loc1_ != null ? _loc1_.name : "";
         }
         return _SafeStr_5194.localizedName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_5194 = "_-pp"
 * @identifier _SafeStr_8257 = "_-Y2x"
 * @identifier _SafeStr_8575 = "_-92u"
 * @identifier _SafeStr_9202 = "_-ys"
 * @identifier _SafeStr_10331 = "_-ii"
 */
