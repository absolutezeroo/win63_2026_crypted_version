package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.widget.events.UseProductItem;
   import com.sulake.room.object.IRoomObject;
   
   public class UseProductView extends AvatarContextInfoButtonView
   {
      
      private static const MODE_NORMAL:int = 0;
      
      private static const MODE_SHAMPOO:int = 1;
      
      private static const MODE_CUSTOM_PART:int = 2;
      
      private static const MODE_CUSTOM_PART_SHAMPOO:int = 3;
      
      private static const MODE_SADDLE:int = 4;
      
      private static const MODE_REVIVE:int = 5;
      
      private static const MODE_REBREED:int = 6;
      
      private static const MODE_FERTILIZE:int = 7;
      
      private var _mode:int;
      
      private var _SafeStr_5258:UseProductItem;
      
      public function UseProductView(param1:AvatarInfoWidget)
      {
         super(param1);
         _SafeStr_4773 = false;
      }
      
      public static function setup(param1:UseProductView, param2:int, param3:String, param4:int, param5:int, param6:UseProductItem) : void
      {
         param1._SafeStr_5258 = param6;
         AvatarContextInfoButtonView.setup(param1,param2,param3,param4,param5,false);
      }
      
      public function get objectId() : int
      {
         return _SafeStr_5258.id;
      }
      
      public function get requestRoomObjectId() : int
      {
         return _SafeStr_5258.requestRoomObjectId;
      }
      
      override public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("WME_OVER",onMouseHoverEvent);
            _window.removeEventListener("WME_OUT",onMouseHoverEvent);
         }
         if(_SafeStr_5258)
         {
            _SafeStr_5258.dispose();
         }
         _SafeStr_5258 = null;
         super.dispose();
      }
      
      private function resolveMode() : void
      {
         var _loc1_:_SafeCls_2302 = null;
         var _loc2_:int = widget.handler.roomSession.roomId;
         var _loc3_:IRoomObject = widget.handler.roomEngine.getRoomObject(_loc2_,_SafeStr_5258.requestRoomObjectId,10);
         if(_loc3_ != null)
         {
            _loc1_ = widget.handler.getFurniData(_loc3_);
         }
         else
         {
            _loc1_ = widget.handler.container.sessionDataManager.getFloorItemData(_SafeStr_5258.requestRoomObjectId);
         }
         if(!_loc1_)
         {
            return;
         }
         _mode = 0;
         switch(_loc1_.category - 13)
         {
            case 0:
               _mode = 1;
               break;
            case 1:
               _mode = 2;
               break;
            case 2:
               _mode = 3;
               break;
            case 3:
               _mode = 4;
               break;
            case 7:
               _mode = 5;
               break;
            case 8:
               _mode = 6;
               break;
            case 9:
               _mode = 7;
               break;
            default:
               _SafeCls_51.log("[UseProductView.open()] Unsupported furniture category: " + _loc1_.category);
         }
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         resolveMode();
         if(_SafeStr_5107)
         {
            activeView = getMinimizedView();
         }
         else
         {
            if(!_window)
            {
               _loc1_ = XmlAsset(_SafeStr_4549.assets.getAssetByName("use_product_menu")).content as XML;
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
            _window.findChildByName("name").caption = _userName;
            _window.visible = false;
            activeView = _window;
            updateButtons();
         }
      }
      
      public function updateButtons() : void
      {
         var _loc2_:int = 0;
         if(!_window || !_SafeStr_4566)
         {
            return;
         }
         _SafeStr_4566.autoArrangeItems = false;
         var _loc1_:int = _SafeStr_4566.numListItems;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _SafeStr_4566.getListItemAt(_loc2_).visible = false;
            _loc2_++;
         }
         switch(_mode)
         {
            case 0:
               showButton("use_product");
               break;
            case 1:
               showButton("use_product_shampoo");
               break;
            case 2:
               showButton("use_product_custom_part");
               break;
            case 3:
               showButton("use_product_custom_part_shampoo");
               break;
            case 4:
               if(_SafeStr_5258.replace)
               {
                  showButton("replace_product_saddle");
                  break;
               }
               showButton("use_product_saddle");
               break;
            case 5:
               showButton("revive_monsterplant");
               break;
            case 6:
               showButton("rebreed_monsterplant");
               break;
            case 7:
               showButton("fertilize_monsterplant");
         }
         _SafeStr_4566.autoArrangeItems = true;
         _SafeStr_4566.visible = true;
      }
      
      override protected function buttonEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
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
               _loc3_ = true;
               switch(param2.parent.name)
               {
                  case "use_product":
                  case "use_product_shampoo":
                  case "use_product_custom_part":
                  case "use_product_custom_part_shampoo":
                  case "use_product_saddle":
                  case "replace_product_saddle":
                  case "revive_monsterplant":
                  case "rebreed_monsterplant":
                  case "fertilize_monsterplant":
                     widget.showUseProductConfirmation(_SafeStr_5258.requestRoomObjectId,_SafeStr_5258.targetRoomObjectId,_SafeStr_5258.requestInventoryStripId);
               }
            }
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
         if(_loc3_)
         {
            widget.removeUseProductViews();
         }
      }
      
      private function changeMode(param1:int) : void
      {
         _mode = param1;
         updateButtons();
      }
      
      private function get widget() : AvatarInfoWidget
      {
         return _SafeStr_4549 as AvatarInfoWidget;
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
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4773 = "_-Qw"
 * @identifier _SafeStr_5107 = "_-M2e"
 * @identifier _SafeStr_5258 = "_-AS"
 */
