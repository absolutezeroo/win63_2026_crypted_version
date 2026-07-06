package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   
   public class FurniProductContainer extends ProductContainer
   {
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      public function FurniProductContainer(param1:_SafeCls_1800, param2:Vector.<_SafeCls_1970>, param3:HabboCatalog, param4:_SafeCls_2302)
      {
         super(param1,param2,param3);
         _SafeStr_5194 = param4;
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         var _loc3_:_SafeCls_2163 = null;
         switch(_SafeStr_5194.type)
         {
            case "s":
               _loc3_ = catalog.roomEngine.getFurnitureIcon(_SafeStr_5194.id,this);
               break;
            case "i":
               _loc3_ = catalog.roomEngine.getWallItemIcon(_SafeStr_5194.id,this);
         }
         if(_loc3_)
         {
            setIconImage(_loc3_.data,true);
         }
      }
      
      override public function activate() : void
      {
         super.activate();
         var _loc1_:Boolean = _offer != null && _offer.page != null && _offer.page.isBuilderPage;
         if(_offer != null && _offer.offerId > -1)
         {
            catalog.sendGetProductOffer(_offer.offerId);
         }
         else if(_SafeStr_5194.rentOfferId > -1 && !_loc1_)
         {
            catalog.sendGetProductOffer(_SafeStr_5194.rentOfferId);
         }
         else if(_SafeStr_5194.purchaseOfferId > -1)
         {
            catalog.sendGetProductOffer(_SafeStr_5194.purchaseOfferId);
         }
      }
      
      override public function get isLazy() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_5194 = "_-pp"
 */
