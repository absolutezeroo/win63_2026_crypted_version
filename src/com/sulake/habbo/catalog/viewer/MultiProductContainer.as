package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   
   public class MultiProductContainer extends SingleProductContainer
   {
      
      public function MultiProductContainer(param1:_SafeCls_1800, param2:Vector.<_SafeCls_1970>, param3:HabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         super.initProductIcon(param1);
         var _loc3_:_SafeCls_1728 = _SafeStr_4550.findChildByName("multiContainer");
         if(_loc3_)
         {
            _loc3_.visible = true;
         }
         var _loc4_:ITextWindow = _SafeStr_4550.findChildByName("multiCounter") as ITextWindow;
         if(_loc4_)
         {
            _loc4_.text = "x" + firstProduct.productCount;
         }
         this.setClubIconLevel(offer.clubLevel);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeStr_4550 = "_-X1r"
 */
