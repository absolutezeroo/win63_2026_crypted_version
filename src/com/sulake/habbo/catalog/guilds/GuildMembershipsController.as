package com.sulake.habbo.catalog.guilds
{
   import _SafePkg_1731._SafeCls_1876;
   import _SafePkg_1789._SafeCls_3175;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.GuildSelectorCatalogWidget;
   
   public class GuildMembershipsController
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_5353:GuildSelectorCatalogWidget;
      
      public function GuildMembershipsController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
      }
      
      public function dispose() : void
      {
         _catalog = null;
         _SafeStr_5353 = null;
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
      
      public function registerGuildSelectorWidget(param1:GuildSelectorCatalogWidget) : void
      {
         _SafeStr_5353 = param1;
         _catalog.connection.send(new _SafeCls_3175());
      }
      
      public function unregisterGuildSelectorWidget(param1:GuildSelectorCatalogWidget) : void
      {
         if(_SafeStr_5353 == param1)
         {
            _SafeStr_5353 = null;
         }
         else
         {
            _SafeCls_51.log("ERROR: Tried to unregister a nonregistered group selector catalog widget");
         }
      }
      
      public function onGuildMembershipsMessageEvent(param1:_SafeCls_1876) : void
      {
         var _loc2_:Array = param1.guilds.slice(0,param1.guilds.length);
         if(_SafeStr_5353 && !_SafeStr_5353.disposed)
         {
            _SafeStr_5353.populateAndSelectFavorite(_loc2_);
            _SafeStr_5353.selectFirstOffer();
         }
      }
      
      public function onGuildVisualSettingsChanged(param1:int) : void
      {
         if(_SafeStr_5353 != null)
         {
            _catalog.connection.send(new _SafeCls_3175());
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1876 = "_-x5"
 * @identifier _SafeCls_3175 = "_-D1X"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_5353 = "_-V2x"
 */
