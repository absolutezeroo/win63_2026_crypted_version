package com.sulake.habbo.catalog
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.navigation.RequestedPage;
   import com.sulake.habbo.catalog.navigation._SafeCls_1783;
   import com.sulake.habbo.catalog.viewer.CatalogViewer;
   
   public class CatalogWindowState
   {
      
      public var catalogType:String;
      
      public var mainContainer:_SafeCls_1828;
      
      public var catalogViewer:CatalogViewer;
      
      public var catalogNavigator:_SafeCls_1783;
      
      public var _SafeStr_5319:RequestedPage;
      
      public var lastPageRequestId:int = -1;
      
      public function CatalogWindowState(param1:String)
      {
         super();
         this.catalogType = param1;
         _SafeStr_5319 = new RequestedPage();
      }
      
      public function dispose() : void
      {
         if(catalogViewer != null)
         {
            catalogViewer.dispose();
            catalogViewer = null;
         }
         if(catalogNavigator != null)
         {
            catalogNavigator.dispose();
            catalogNavigator = null;
         }
         if(mainContainer != null)
         {
            mainContainer.dispose();
            mainContainer = null;
         }
         _SafeStr_5319 = null;
         catalogType = null;
         lastPageRequestId = -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1783 = "_-V3"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_5319 = "_-B2X"
 */
