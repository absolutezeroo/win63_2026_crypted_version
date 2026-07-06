package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer._SafeCls_2035;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetInitPurchaseEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetUpdateRoomPreviewEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class RoomPreviewCatalogWidget extends CatalogWidget implements _SafeCls_2805, _SafeCls_1739, _SafeCls_2035
   {
      
      private var _imageResultIdRoom:int = -1;
      
      private var _SafeStr_8074:int = -1;
      
      private var _SafeStr_5199:BitmapData = null;
      
      private var _SafeStr_5151:BitmapData = null;
      
      private var _SafeStr_5137:Object;
      
      private var _offer:_SafeCls_1800;
      
      public function RoomPreviewCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5199 != null)
         {
            _SafeStr_5199.dispose();
            _SafeStr_5199 = null;
         }
         if(_SafeStr_5151 != null)
         {
            _SafeStr_5151.dispose();
            _SafeStr_5151 = null;
         }
         events.removeEventListener("UPDATE_ROOM_PREVIEW",onUpdateRoomPreview);
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         var _loc1_:_SafeCls_2133 = window.getChildByName("catalog_floor_preview_example") as _SafeCls_2133;
         _loc1_.procedure = eventProc;
         events.addEventListener("UPDATE_ROOM_PREVIEW",onUpdateRoomPreview);
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         return true;
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _offer = param1.offer;
      }
      
      private function eventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_UP")
         {
            _SafeStr_5137 = null;
         }
         else if(param1.type == "WME_DOWN")
         {
            if(param2 == null)
            {
               return;
            }
            _SafeStr_5137 = param2;
         }
         else if(param1.type == "WME_OUT" && _SafeStr_5137 != null && _SafeStr_5137 == param2)
         {
            if(_offer)
            {
               (page.viewer.catalog as HabboCatalog).requestSelectedItemToMover(this,_offer);
               _SafeStr_5137 = null;
            }
         }
         else if(param1.type == "WME_UP")
         {
            _SafeStr_5137 == null;
         }
         else if(param1.type == "WME_CLICK")
         {
            _SafeStr_5137 == null;
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            _SafeStr_5137 = null;
         }
      }
      
      public function onDragAndDropDone(param1:Boolean, param2:String) : void
      {
         if(disposed)
         {
            return;
         }
         if(param1)
         {
            events.dispatchEvent(new CatalogWidgetInitPurchaseEvent(false,param2));
         }
      }
      
      public function stopDragAndDrop() : void
      {
      }
      
      private function onUpdateRoomPreview(param1:CatalogWidgetUpdateRoomPreviewEvent) : void
      {
         var _loc4_:BitmapData = null;
         var _loc2_:BitmapData = null;
         var _loc3_:_SafeCls_2163 = page.viewer.roomEngine.getRoomImage(param1.floorType,param1.wallType,param1.landscapeType,param1.tileSize,this,"ads_twi_windw");
         var _loc5_:_SafeCls_2163 = page.viewer.roomEngine.getGenericRoomObjectImage("ads_twi_windw","",new Vector3d(180,0,0),param1.tileSize,this);
         if(_loc3_ != null && _loc5_ != null)
         {
            _imageResultIdRoom = _loc3_.id;
            _SafeStr_8074 = _loc5_.id;
            _loc4_ = _loc3_.data as BitmapData;
            _loc2_ = _loc5_.data as BitmapData;
            if(_SafeStr_5199 != null)
            {
               _SafeStr_5199.dispose();
            }
            if(_SafeStr_5151 != null)
            {
               _SafeStr_5151.dispose();
            }
            _SafeStr_5199 = _loc4_;
            _SafeStr_5151 = _loc2_;
            setRoomImage(_loc4_,_loc2_);
         }
      }
      
      private function setRoomImage(param1:BitmapData, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_2133 = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         if(param1 != null && param2 != null && !window.disposed)
         {
            _loc3_ = window.getChildByName("catalog_floor_preview_example") as _SafeCls_2133;
            if(_loc3_ != null)
            {
               if(_loc3_.bitmap == null)
               {
                  _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,16777215);
               }
               _loc5_ = -45;
               _loc4_ = 20;
               _loc3_.bitmap.fillRect(_loc3_.bitmap.rect,16777215);
               _loc6_ = (_loc3_.width - param1.width) / 2 + _loc5_;
               _loc7_ = (_loc3_.height - param1.height) / 2 + _loc4_;
               _loc3_.bitmap.copyPixels(param1,param1.rect,new Point(_loc6_,_loc7_),null,null,true);
               _loc9_ = _loc3_.width / 2 + _loc5_;
               _loc8_ = _loc3_.height / 2 + _loc4_ - param2.height;
               _loc9_ += 1;
               _loc8_ += 44;
               _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(_loc9_,_loc8_),null,null,true);
               _loc3_.invalidate();
            }
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         switch(param1)
         {
            case _imageResultIdRoom:
               _imageResultIdRoom = 0;
               if(_SafeStr_5199 != null)
               {
                  _SafeStr_5199.dispose();
               }
               _SafeStr_5199 = param2;
               break;
            case _SafeStr_8074:
               _SafeStr_8074 = 0;
               if(_SafeStr_5151 != null)
               {
                  _SafeStr_5151.dispose();
               }
               _SafeStr_5151 = param2;
         }
         if(_SafeStr_5199 != null && _SafeStr_5151 != null)
         {
            setRoomImage(_SafeStr_5199,_SafeStr_5151);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2035 = "_-cP"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_5137 = "_-Y28"
 * @identifier _SafeStr_5151 = "_-92N"
 * @identifier _SafeStr_5199 = "_-DE"
 * @identifier _SafeStr_8074 = "_-Y1K"
 */
