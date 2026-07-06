package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import flash.events.Event;
   
   public class CatalogViewer implements _SafeCls_2234
   {
      
      private var _catalog:HabboCatalog;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4780:String;
      
      private var _SafeStr_4734:_SafeCls_2128;
      
      private var _forceRefresh:Boolean;
      
      private var _SafeStr_8472:int;
      
      public function CatalogViewer(param1:HabboCatalog, param2:_SafeCls_1828, param3:String)
      {
         super();
         _catalog = param1;
         _container = param2;
         _SafeStr_4780 = param3;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _catalog.roomEngine;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4734)
         {
            _SafeStr_4734.dispose();
            _SafeStr_4734 = null;
         }
         _catalog = null;
         _container = null;
         _SafeStr_4780 = null;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get catalogType() : String
      {
         return _SafeStr_4780;
      }
      
      public function get mainContainer() : _SafeCls_1828
      {
         return _container == null ? null : _container.parent as _SafeCls_1828;
      }
      
      public function showCatalogPage(param1:int, param2:String, param3:_SafeCls_1886, param4:Vector.<_SafeCls_1800>, param5:int, param6:Boolean) : void
      {
         _SafeCls_51.log("[Catalog Viewer] Show Catalog Page: " + [param1,param2,param4.length,param5]);
         if(_SafeStr_4734 != null)
         {
            if(!_forceRefresh && _SafeStr_4734.pageId == param1)
            {
               if(param5 > -1)
               {
                  _SafeStr_4734.selectOffer(param5);
               }
               return;
            }
            disposeCurrentPage();
         }
         var _loc7_:_SafeCls_2128;
         _SafeStr_4734 = _loc7_ = new CatalogPage(this,param1,param2,param3,param4,_catalog,param6);
         _SafeStr_8472 = param1 > -12345678 ? param1 : _SafeStr_8472;
         if(_loc7_.window != null)
         {
            _container.addChild(_loc7_.window);
            _loc7_.window.height = _container.height;
            _container.width = _loc7_.window.width;
            _container.x = _container.parent.width - _container.width - 8;
            setLeftPaneVisibility(_container.x >= 130);
         }
         else
         {
            _SafeCls_51.log("[CatalogViewer] No window for page: " + param2);
         }
         _container.visible = true;
         _forceRefresh = false;
         _loc7_.selectOffer(param5);
      }
      
      public function disposeCurrentPage() : void
      {
         if(_SafeStr_4734 != null)
         {
            _container.removeChild(_SafeStr_4734.window);
            _SafeStr_4734.dispose();
            _container.invalidate();
         }
      }
      
      public function catalogWindowClosed() : void
      {
         if(_SafeStr_4734 != null)
         {
            _SafeStr_4734.closed();
         }
      }
      
      public function dispatchWidgetEvent(param1:Event) : Boolean
      {
         return _SafeStr_4734.dispatchWidgetEvent(param1);
      }
      
      public function getCurrentLayoutCode() : String
      {
         if(_SafeStr_4734 == null)
         {
            return "";
         }
         return _SafeStr_4734.layoutCode;
      }
      
      public function get currentPage() : _SafeCls_2128
      {
         return _SafeStr_4734;
      }
      
      public function showSearchResults(param1:Vector.<_SafeCls_1800>) : void
      {
         if(_SafeStr_4734 != null)
         {
            _container.removeChild(_SafeStr_4734.window);
            _SafeStr_4734.dispose();
         }
         var _loc2_:_SafeCls_2128 = new CatalogPage(this,-1,"default_3x3",new PageLocalization(["catalog_header_roombuilder","credits_v3_teaser"],["${catalog.search.results}"]),param1,_catalog,false,1);
         _SafeStr_4734 = _loc2_;
         if(_loc2_.window != null)
         {
            _container.addChild(_loc2_.window);
            _loc2_.window.width = _container.width;
            _loc2_.window.height = _container.height;
         }
         else
         {
            _SafeCls_51.log("[CatalogViewer] No window for page: <SEARCH>");
         }
         _container.visible = true;
      }
      
      public function get viewerTags() : Array
      {
         return _container ? _container.tags : [];
      }
      
      public function setForceRefresh() : void
      {
         _forceRefresh = true;
      }
      
      public function get previousPageId() : int
      {
         return _SafeStr_8472;
      }
      
      private function setLeftPaneVisibility(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1828 = mainContainer;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = _loc2_.findChildByName("navigationContainer") as _SafeCls_1828;
         if(_loc3_ != null)
         {
            _loc3_.visible = param1;
         }
         _loc3_ = _loc2_.findChildByName("searchContainer") as _SafeCls_1828;
         if(_loc3_ != null)
         {
            _loc3_.visible = param1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1886 = "_-x18"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2234 = "_-01Q"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_4780 = "_-eT"
 * @identifier _SafeStr_8472 = "_-Qx"
 */
