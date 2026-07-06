package com.sulake.habbo.ui.widget.furniture.guildfurnicontextmenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.groups._SafeCls_92;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_1870;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextInfoView;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class GuildFurnitureContextMenuView extends FurnitureContextInfoView
   {
      
      protected var _SafeStr_6331:_SafeCls_92;
      
      protected var _windowManager:_SafeCls_63;
      
      public var _SafeStr_8144:int = -1;
      
      public var _SafeStr_7965:int = -1;
      
      public var _SafeStr_8163:Boolean = false;
      
      public var _SafeStr_7709:Boolean = false;
      
      public function GuildFurnitureContextMenuView(param1:_SafeCls_1870, param2:_SafeCls_92, param3:_SafeCls_63)
      {
         super(param1);
         _SafeStr_4773 = false;
         _SafeStr_6331 = param2;
         _windowManager = param3;
      }
      
      override public function dispose() : void
      {
         _SafeStr_6331 = null;
         _windowManager = null;
         super.dispose();
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         var _loc2_:IRegionWindow = null;
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         if(_SafeStr_5107)
         {
            activeView = getMinimizedView();
         }
         else
         {
            if(!_window)
            {
               _loc1_ = XmlAsset(_SafeStr_4549.assets.getAssetByName("guild_furni_menu")).content as XML;
               _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_,0) as _SafeCls_1828;
               if(!_window)
               {
                  return;
               }
               _window.addEventListener("WME_OVER",onMouseHoverEvent);
               _window.addEventListener("WME_OUT",onMouseHoverEvent);
               _window.findChildByName("minimize").addEventListener("WME_CLICK",onMinimize);
               _window.findChildByName("minimize").addEventListener("WME_OVER",onMinimizeHover);
               _window.findChildByName("minimize").addEventListener("WME_OUT",onMinimizeHover);
            }
            _SafeStr_4566 = _window.findChildByName("buttons") as IItemListWindow;
            _SafeStr_4566.procedure = buttonEventProc;
            _loc2_ = _window.findChildByName("profile_link") as IRegionWindow;
            if(_loc2_)
            {
               _loc2_.procedure = buttonEventProc;
               _loc2_.toolTipCaption = widget.localizations.getLocalization("infostand.profile.link.tooltip","Click to view profile");
               _loc2_.toolTipDelay = 100;
            }
            _window.findChildByName("name").caption = _SafeStr_5263;
            _window.visible = false;
            activeView = _window;
            updateButtons();
            _SafeStr_4722 = false;
         }
      }
      
      protected function updateButtons() : void
      {
         if(!_window || !_SafeStr_4566)
         {
            return;
         }
         _SafeStr_4566.autoArrangeItems = false;
         showButton("join",!_SafeStr_8163,true);
         showButton("open_forum",_SafeStr_7709,true);
         _SafeStr_4566.autoArrangeItems = true;
         _SafeStr_4566.visible = true;
      }
      
      override protected function buttonEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:_SafeCls_50 = null;
         if(disposed)
         {
            return;
         }
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               switch(param2.parent.name)
               {
                  case "join":
                     widget.handler.sendJoinToGroupMessage(_SafeStr_8144);
                     showButton("join",!_SafeStr_8163,false);
                     break;
                  case "home_room":
                     widget.handler.sendGoToHomeRoomMessage(_SafeStr_7965);
                     break;
                  case "open_forum":
                     if(widget != null && widget.roomEngine != null)
                     {
                        _loc4_ = widget.roomEngine as _SafeCls_50;
                        if(_loc4_.context != null)
                        {
                           _loc4_.context.createLinkEvent("groupforum/" + _SafeStr_8144);
                        }
                     }
               }
            }
            if(param2.name == "profile_link")
            {
               _SafeStr_6331.openGroupInfo(_SafeStr_8144);
            }
            _loc3_ = true;
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
         if(_loc3_)
         {
            _SafeStr_4549.removeView(this,false);
         }
      }
      
      private function get widget() : FurnitureContextMenuWidget
      {
         return _SafeStr_4549 as FurnitureContextMenuWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_92 = "_-m0"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4722 = "_-qg"
 * @identifier _SafeStr_4773 = "_-Qw"
 * @identifier _SafeStr_5107 = "_-M2e"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_6331 = "_-A2f"
 * @identifier _SafeStr_7709 = "_-ZA"
 * @identifier _SafeStr_7965 = "_-B2B"
 * @identifier _SafeStr_8144 = "_-HP"
 * @identifier _SafeStr_8163 = "_-o1v"
 */
