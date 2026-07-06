package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.catalog.guilds.GuildMembershipsController;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetGuildSelectedEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class GuildBadgeViewCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _SafeStr_5907:GuildMembershipsController;
      
      public function GuildBadgeViewCatalogWidget(param1:_SafeCls_1828, param2:GuildMembershipsController)
      {
         super(param1);
         _SafeStr_5907 = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_5907 = null;
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("guildBadgeViewWidget");
         events.addEventListener("GUILD_SELECTED",onGuildSelected);
         return true;
      }
      
      private function onGuildSelected(param1:CatalogWidgetGuildSelectedEvent) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_2654 = _SafeCls_2270(_window.findChildByName("badge")).widget as _SafeCls_2654;
         if(_loc2_ != null)
         {
            _loc2_.badgeId = param1.badgeCode;
            _loc2_.groupId = param1.guildId;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_5907 = "_-91J"
 */
