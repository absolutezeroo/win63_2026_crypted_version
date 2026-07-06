package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_1870;
   
   public class MonsterPlantSeedContextMenuView extends FurnitureContextInfoView
   {
      
      private var _SafeStr_8829:int;
      
      public function MonsterPlantSeedContextMenuView(param1:_SafeCls_1870)
      {
         super(param1);
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         var _loc2_:_SafeCls_1728 = null;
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
               _loc1_ = XmlAsset(_SafeStr_4549.assets.getAssetByName("monsterplant_seed_menu")).content as XML;
               _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_,0) as _SafeCls_1828;
               if(!_window)
               {
                  return;
               }
               _window.addEventListener("WME_OVER",onMouseHoverEvent);
               _window.addEventListener("WME_OUT",onMouseHoverEvent);
               _loc2_ = _window.findChildByName("minimize");
               if(_loc2_ != null)
               {
                  _loc2_.addEventListener("WME_CLICK",onMinimize);
                  _loc2_.addEventListener("WME_OVER",onMinimizeHover);
                  _loc2_.addEventListener("WME_OUT",onMinimizeHover);
               }
            }
            _window.findChildByName("furni_name").caption = "${furni.mnstr_seed.name}";
            _window.findChildByName("buttons").procedure = buttonEventProc;
            _window.visible = false;
            activeView = _window;
            _SafeStr_4722 = false;
         }
      }
      
      override protected function buttonEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:FurnitureContextMenuWidget = null;
         if(disposed || !_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               var _loc5_:String = param2.parent.name;
               if("use" === _loc5_)
               {
                  _loc4_ = _SafeStr_4549 as FurnitureContextMenuWidget;
                  if(_loc4_ != null)
                  {
                     _loc4_.showPlantSeedConfirmationDialog(_SafeStr_5216);
                  }
               }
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
      
      public function set objectCategory(param1:int) : void
      {
         _SafeStr_8829 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4722 = "_-qg"
 * @identifier _SafeStr_5107 = "_-M2e"
 * @identifier _SafeStr_5216 = "_-r1l"
 * @identifier _SafeStr_8829 = "_-r1z"
 */
