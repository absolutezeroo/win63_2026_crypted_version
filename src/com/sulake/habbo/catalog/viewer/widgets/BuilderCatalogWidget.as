package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_2737._SafeCls_2736;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetRoomChangedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   
   public class BuilderCatalogWidget extends CatalogWidget implements _SafeCls_2805, _SafeCls_47
   {
      
      private var _catalog:HabboCatalog;
      
      private var _offer:_SafeCls_1800;
      
      private var _SafeStr_7076:_SafeCls_2736;
      
      public function BuilderCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
         _SafeStr_7076 = new _SafeCls_2736(onYouAreOwner);
         _catalog.connection.addMessageEvent(_SafeStr_7076);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_catalog != null && _catalog.connection != null)
         {
            _catalog.connection.removeMessageEvent(_SafeStr_7076);
            _SafeStr_7076 = null;
            _catalog = null;
         }
         events.removeEventListener("SELECT_PRODUCT",onSelectProduct);
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(!page.isBuilderPage)
         {
            _window.visible = false;
            return true;
         }
         attachWidgetView("builderWidget");
         updateButtons(false);
         _window.procedure = windowProcedure;
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("CWE_ROOM_CHANGED",onRoomChanged);
         return true;
      }
      
      private function onRoomChanged(param1:CatalogWidgetRoomChangedEvent) : void
      {
         updateButtons(false);
      }
      
      private function onYouAreOwner(param1:_SafeCls_2736) : void
      {
         if(!page.isBuilderPage)
         {
            return;
         }
         updateButtons(true);
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "place_one":
               _catalog.requestSelectedItemToMover(null,_offer);
               break;
            case "place_many":
               _catalog.requestSelectedItemToMover(null,_offer,true);
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         _offer = param1.offer;
         updateButtons(false);
      }
      
      private function updateButtons(param1:Boolean) : void
      {
         var _loc2_:IStaticBitmapWrapperWindow = null;
         var _loc4_:_SafeCls_1728 = null;
         if(!_window || !_window.visible)
         {
            return;
         }
         var _loc3_:int = _catalog.getBuilderFurniPlaceableStatusForOffer(_offer);
         if(_loc3_ == 4 && param1)
         {
            _loc3_ = 0;
         }
         if(_loc3_ == 0)
         {
            _SafeCls_2013(_window.findChildByName("place_one")).enable();
            _SafeCls_2013(_window.findChildByName("place_many")).enable();
            _window.findChildByName("error_container").visible = false;
         }
         else
         {
            _SafeCls_2013(_window.findChildByName("place_one")).disable();
            _SafeCls_2013(_window.findChildByName("place_many")).disable();
            _window.findChildByName("error_container").visible = true;
            _loc2_ = _window.findChildByName("error_icon") as IStaticBitmapWrapperWindow;
            _loc4_ = _window.findChildByName("error_message");
            switch(_loc3_ - 1)
            {
               case 0:
                  _window.findChildByName("error_container").visible = false;
                  break;
               case 1:
                  _loc2_.assetUri = "icons_builder_error_furnilimit";
                  _loc4_.caption = "${builder.placement_widget.error.limit_reached}";
                  break;
               case 2:
                  _loc2_.assetUri = "icons_builder_error_notroom";
                  _loc4_.caption = "${builder.placement_widget.error.not_in_room}";
                  break;
               case 3:
                  _loc2_.assetUri = "icons_builder_error_room";
                  _loc4_.caption = "${builder.placement_widget.error.not_group_admin}";
                  break;
               case 4:
                  _loc2_.assetUri = "icons_builder_error_grouproom";
                  _loc4_.caption = "${builder.placement_widget.error.group_room}";
                  break;
               case 5:
                  _loc2_.assetUri = "icons_builder_error_userinroom";
                  _loc4_.caption = "${builder.placement_widget.error.visitors}";
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2736 = "_-ds"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafePkg_2737 = "_-ub"
 * @identifier _SafeStr_7076 = "_-411"
 */
