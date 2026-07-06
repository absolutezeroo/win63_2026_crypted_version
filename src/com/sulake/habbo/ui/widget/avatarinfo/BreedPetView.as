package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.ui.widget.events.UseProductItem;
   
   public class BreedPetView extends AvatarContextInfoButtonView
   {
      
      private static const MODE_NORMAL:int = 0;
      
      private var _mode:int;
      
      private var _SafeStr_5258:UseProductItem;
      
      private var _SafeStr_8845:Boolean;
      
      public function BreedPetView(param1:AvatarInfoWidget)
      {
         super(param1);
         _SafeStr_4773 = false;
      }
      
      public static function setup(param1:BreedPetView, param2:int, param3:String, param4:int, param5:int, param6:UseProductItem, param7:Boolean) : void
      {
         param1._SafeStr_5258 = param6;
         param1._SafeStr_8845 = param7;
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
         var _loc1_:int = widget.handler.roomSession.roomId;
         _mode = 0;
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
               _loc1_ = XmlAsset(_SafeStr_4549.assets.getAssetByName("breed_pet_menu")).content as XML;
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
               if(_SafeStr_8845)
               {
                  showButton("breed");
               }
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
               var _loc5_:String = param2.parent.name;
               if("breed" === _loc5_)
               {
                  widget.showBreedMonsterPlantsConfirmationView(_SafeStr_5258.requestRoomObjectId,_SafeStr_5258.targetRoomObjectId,false);
               }
            }
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
         if(_loc3_)
         {
            widget.removeBreedPetViews();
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
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4773 = "_-Qw"
 * @identifier _SafeStr_5107 = "_-M2e"
 * @identifier _SafeStr_5258 = "_-AS"
 * @identifier _SafeStr_8845 = "_-G2P"
 */
