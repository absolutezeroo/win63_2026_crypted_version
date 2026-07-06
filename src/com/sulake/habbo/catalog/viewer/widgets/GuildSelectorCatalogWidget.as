package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_1731._SafeCls_3623;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components._SafeCls_2568;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.guilds.GuildMembershipsController;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetGuildSelectedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetToggleEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class GuildSelectorCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private static const CATALOG_PAGE_LAYOUT_WIDGET_NAME:String = "guild_selector";
      
      private static const _SafeStr_10934:String = "guild_selector_widget_item";
      
      private static const GUILD_COLORS_BMP_BORDER_COLOR:uint = 0;
      
      private static const GUILD_COLORS_BMP_BORDER_WIDTH:int = 1;
      
      private static const GUILD_COLORS_BMP_HEIGHT:int = 14;
      
      private static const GUILD_COLORS_BMP_WIDTH:int = 21;
      
      private var _SafeStr_4971:_SafeCls_2568;
      
      protected var _SafeStr_5907:GuildMembershipsController;
      
      private var _SafeStr_7641:Array;
      
      private var _SafeStr_6718:_SafeCls_1728;
      
      private var _membersOnlyInfo:_SafeCls_1728;
      
      private var _SafeStr_6096:int = -1;
      
      public function GuildSelectorCatalogWidget(param1:_SafeCls_1828, param2:GuildMembershipsController)
      {
         super(param1);
         _SafeStr_5907 = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            events.removeEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
            page.dispatchWidgetEvent(new CatalogWidgetGuildSelectedEvent(-1,"","",""));
            if(_SafeStr_4971)
            {
               _SafeStr_4971.procedure = null;
               _SafeStr_4971 = null;
            }
            _SafeStr_6718 = null;
            _membersOnlyInfo = null;
            if(_SafeStr_5907)
            {
               _SafeStr_5907.unregisterGuildSelectorWidget(this);
               _SafeStr_5907 = null;
            }
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         attachWidgetView("guildSelectorWidget");
         _SafeStr_6718 = window.findChildByName("guild_selector");
         _membersOnlyInfo = window.findChildByName("members_only");
         var _loc1_:_SafeCls_1728 = window.findChildByName("find_groups_button");
         if(_loc1_)
         {
            _loc1_.addEventListener("WME_CLICK",onFindGroups);
         }
         _SafeStr_4971 = _window.findChildByName("guild_selector") as _SafeCls_2568;
         if(_SafeStr_4971)
         {
            _SafeStr_4971.procedure = dropMenuEventProc;
         }
         else
         {
            _SafeCls_51.log("ERROR: Missing \'guild_selector\' itemlist_dropmenu component from page layout xml");
         }
         _SafeStr_6718.visible = false;
         _membersOnlyInfo.visible = false;
         return true;
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         _SafeStr_5907.registerGuildSelectorWidget(this);
         events.dispatchEvent(new CatalogWidgetEvent("CWE_EXTRA_PARAM_REQUIRED_FOR_BUY"));
      }
      
      public function populateAndSelectFavorite(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:_SafeCls_3623 = null;
         var _loc2_:int = -1;
         _SafeStr_7641 = filterGroupMemberships(param1);
         var _loc3_:Boolean = param1.length > 0;
         events.dispatchEvent(new CatalogWidgetToggleEvent("purchaseWidget",_loc3_));
         _SafeStr_6718.visible = _loc3_;
         _membersOnlyInfo.visible = !_loc3_;
         var _loc6_:int = _SafeStr_4971.numMenuItems;
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _SafeStr_4971.removeMenuItemAt(0);
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_7641.length)
         {
            _loc7_ = _SafeStr_7641[_loc5_];
            _SafeStr_4971.addMenuItem(createDropmenuItemWindow(_loc7_));
            if(_loc7_.favourite)
            {
               _loc2_ = _loc5_;
            }
            _loc5_++;
         }
         if(_SafeStr_6096 == -1)
         {
            if(_loc2_ != -1)
            {
               _SafeStr_4971.selection = _loc2_;
            }
            else if(_SafeStr_4971.numMenuItems > 0)
            {
               _SafeStr_4971.selection = 0;
            }
         }
         else
         {
            _SafeStr_4971.selection = _SafeStr_6096;
         }
      }
      
      protected function filterGroupMemberships(param1:Array) : Array
      {
         return param1;
      }
      
      public function selectFirstOffer() : void
      {
         if(page && page.offers && page.offers.length > 0)
         {
            page.selectOffer(Offer(page.offers[0]).offerId);
         }
      }
      
      private function dropMenuEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:String = param1.type;
         if("WE_SELECTED" === _loc3_)
         {
            selectFromDropList(_SafeStr_4971.selection);
            _SafeStr_6096 = _SafeStr_4971.selection;
         }
      }
      
      private function selectFromDropList(param1:int) : void
      {
         var _loc2_:_SafeCls_3623 = null;
         if(param1 > -1)
         {
            _loc2_ = _SafeStr_7641[param1];
            selectGroup(_loc2_);
         }
      }
      
      protected function selectGroup(param1:_SafeCls_3623) : void
      {
         page.dispatchWidgetEvent(new CatalogWidgetGuildSelectedEvent(param1.groupId,param1.primaryColor,param1.secondaryColor,param1.badgeCode));
         page.dispatchWidgetEvent(new SetRoomPreviewerStuffDataEvent(getPreviewerStuffData(param1.groupId,param1.primaryColor,param1.secondaryColor,param1.badgeCode)));
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(param1.groupId.toString()));
      }
      
      private function createGuildColorsBitmap(param1:uint, param2:uint) : BitmapData
      {
         var _loc3_:BitmapData = new BitmapData(21,14,false,0);
         var _loc5_:int = _loc3_.width / 2 + 1;
         var _loc6_:Rectangle = new Rectangle();
         _loc6_.left = 1;
         _loc6_.top = 1;
         _loc6_.right = _loc5_;
         _loc6_.bottom = _loc3_.height - 1;
         var _loc4_:Rectangle = new Rectangle();
         _loc4_.left = _loc5_;
         _loc4_.top = 1;
         _loc4_.right = _loc3_.width - 1;
         _loc4_.bottom = _loc3_.height - 1;
         _loc3_.fillRect(_loc6_,param1);
         _loc3_.fillRect(_loc4_,param2);
         return _loc3_;
      }
      
      private function createDropmenuItemWindow(param1:_SafeCls_3623) : _SafeCls_1728
      {
         var _loc4_:BitmapData = createGuildColorsBitmap(parseInt(param1.primaryColor,16),parseInt(param1.secondaryColor,16));
         var _loc2_:XML = page.viewer.catalog.assets.getAssetByName("guild_selector_widget_item").content as XML;
         var _loc6_:_SafeCls_1828 = page.viewer.catalog.windowManager.buildFromXML(_loc2_) as _SafeCls_1828;
         var _loc3_:_SafeCls_2133 = _loc6_.findChildByName("guild_colors") as _SafeCls_2133;
         var _loc5_:ILabelWindow = _loc6_.findChildByName("guild_name") as ILabelWindow;
         _loc3_.bitmap = _loc4_;
         _loc5_.caption = param1.groupName;
         return _loc6_;
      }
      
      private function onFindGroups(param1:WindowMouseEvent) : void
      {
         if(page && page.viewer && page.viewer.catalog && page.viewer.catalog.navigator)
         {
            page.viewer.catalog.navigator.performGuildBaseSearch();
         }
      }
      
      private function getPreviewerStuffData(param1:uint, param2:String, param3:String, param4:String) : IStuffData
      {
         var _loc5_:Array = [];
         _loc5_.push("0");
         _loc5_.push(param1.toString());
         _loc5_.push(param4);
         _loc5_.push(param2);
         _loc5_.push(param3);
         var _loc6_:StringArrayStuffData = new StringArrayStuffData();
         _loc6_.setArray(_loc5_);
         return _loc6_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2568 = "_-I2q"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeCls_3623 = "_-Q17"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4971 = "_-Dq"
 * @identifier _SafeStr_5907 = "_-91J"
 * @identifier _SafeStr_6096 = "_-V2I"
 * @identifier _SafeStr_6718 = "_-81u"
 * @identifier _SafeStr_7641 = "_-Z25"
 * @identifier _SafeStr_10934 = "_-T1b"
 */
