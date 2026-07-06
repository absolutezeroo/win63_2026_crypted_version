package com.sulake.habbo.inventory.effects
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.inventory.common.IThumbListDataProvider;
   import com.sulake.habbo.inventory.common.ThumbListManager;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class EffectsView implements IInventoryView
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4570:EffectsModel;
      
      private var _SafeStr_6061:ThumbListManager;
      
      private var _SafeStr_5910:ThumbListManager;
      
      private var _disposed:Boolean = false;
      
      public function EffectsView(param1:EffectsModel, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:IThumbListDataProvider, param6:IThumbListDataProvider)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_5517 = param3;
         _windowManager = param2;
         var _loc9_:_SafeCls_1742 = _SafeStr_5517.getAssetByName("inventory_effects_xml");
         var _loc7_:XmlAsset = XmlAsset(_loc9_);
         _SafeStr_4550 = _SafeCls_1828(_windowManager.buildFromXML(XML(_loc7_.content)));
         _SafeStr_4550.visible = false;
         _SafeStr_4550.procedure = windowEventProc;
         _SafeStr_6061 = new ThumbListManager(_SafeStr_5517,param5,"thumb_bg_png","thumb_bg_selected_png",getActiveThumbListImageWidth(),getActiveThumbListImageHeight());
         _SafeStr_5910 = new ThumbListManager(_SafeStr_5517,param6,"thumb_bg_png","thumb_bg_selected_png",getActiveThumbListImageWidth(),getActiveThumbListImageHeight());
         var _loc10_:_SafeCls_2133 = _SafeStr_4550.findChildByName("active_items_image") as _SafeCls_2133;
         _loc10_.procedure = activeThumbListEventProc;
         var _loc8_:_SafeCls_2133 = _SafeStr_4550.findChildByName("inactive_items_image") as _SafeCls_2133;
         _loc8_.procedure = inactiveThumbListEventProc;
         _SafeStr_4550.procedure = windowEventProc;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _windowManager = null;
            _SafeStr_4570 = null;
            _SafeStr_4550 = null;
            if(_SafeStr_6061 != null)
            {
               _SafeStr_6061.dispose();
               _SafeStr_6061 = null;
            }
            if(_SafeStr_5910 != null)
            {
               _SafeStr_5910.dispose();
               _SafeStr_5910 = null;
            }
            _disposed = true;
         }
      }
      
      public function getActiveThumbListImageWidth() : int
      {
         var _loc1_:_SafeCls_2133 = _SafeStr_4550.findChildByName("active_items_image") as _SafeCls_2133;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.width;
      }
      
      public function getActiveThumbListImageHeight() : int
      {
         var _loc1_:_SafeCls_2133 = _SafeStr_4550.findChildByName("active_items_image") as _SafeCls_2133;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.height;
      }
      
      public function getInactiveThumbListImageWidth() : int
      {
         var _loc1_:_SafeCls_2133 = _SafeStr_4550.findChildByName("inactive_items_image") as _SafeCls_2133;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.width;
      }
      
      public function getInactiveThumbListImageHeight() : int
      {
         var _loc1_:_SafeCls_2133 = _SafeStr_4550.findChildByName("inactive_items_image") as _SafeCls_2133;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.height;
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(_SafeStr_4550 == null)
         {
            return null;
         }
         if(_SafeStr_4550.disposed)
         {
            return null;
         }
         return _SafeStr_4550;
      }
      
      public function updateListViews() : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         if(_SafeStr_4550.disposed)
         {
            return;
         }
         _SafeStr_5910.updateImageFromList();
         _SafeStr_6061.updateImageFromList();
         var _loc2_:_SafeCls_2133 = _SafeStr_4550.findChildByName("inactive_items_image") as _SafeCls_2133;
         var _loc4_:BitmapData = _SafeStr_5910.getListImage();
         _loc2_.bitmap = _loc4_;
         _loc2_.width = _loc4_.width;
         _loc2_.height = _loc4_.height;
         _loc2_.invalidate();
         var _loc3_:_SafeCls_2133 = _SafeStr_4550.findChildByName("active_items_image") as _SafeCls_2133;
         var _loc1_:BitmapData = _SafeStr_6061.getListImage();
         _loc3_.bitmap = _loc1_;
         _loc3_.width = _loc1_.width;
         _loc3_.height = _loc1_.height;
         _loc3_.invalidate();
      }
      
      public function updateActionView() : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         if(_SafeStr_4550.disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_2013 = _SafeStr_4550.findChildByName("activateEffect_button") as _SafeCls_2013;
         var _loc3_:ITextWindow = _SafeStr_4550.findChildByName("effectDescriptionText") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc3_ == null)
         {
            return;
         }
         var _loc1_:Effect = _SafeStr_4570.getSelectedEffect(-1);
         if(_loc1_ == null)
         {
            _loc2_.disable();
            setEffectDescriptionImage(null);
            _loc3_.text = "${inventory.effects.defaultdescription}";
         }
         else if(_loc1_.isActive)
         {
            _loc2_.disable();
            setEffectDescriptionImage(_loc1_.iconImage);
            _loc3_.text = "${inventory.effects.active}";
            _windowManager.registerLocalizationParameter("inventory.effects.active","timeleft",convertSecondsToTime(_loc1_.secondsLeft));
            _windowManager.registerLocalizationParameter("inventory.effects.active","duration",convertSecondsToTime(_loc1_.duration));
            _windowManager.registerLocalizationParameter("inventory.effects.active","itemcount",String(_loc1_.amountInInventory));
         }
         else
         {
            _loc2_.enable();
            setEffectDescriptionImage(_loc1_.iconImage);
            _loc3_.text = "${inventory.effects.inactive}";
            _windowManager.registerLocalizationParameter("inventory.effects.inactive","duration",convertSecondsToTime(_loc1_.duration));
            _windowManager.registerLocalizationParameter("inventory.effects.inactive","itemcount",String(_loc1_.amountInInventory));
         }
      }
      
      private function setEffectDescriptionImage(param1:BitmapData) : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         if(_SafeStr_4550.disposed)
         {
            return;
         }
         var _loc3_:_SafeCls_2133 = _SafeStr_4550.findChildByName("effectDescriptionImage") as _SafeCls_2133;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.bitmap == null)
         {
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,false);
         }
         if(param1 == null)
         {
            param1 = new BitmapData(_loc3_.width,_loc3_.height);
         }
         var _loc2_:Point = new Point((_loc3_.width - param1.width) / 2,(_loc3_.height - param1.height) / 2);
         _loc3_.bitmap.copyPixels(param1,param1.rect,_loc2_,null,null,false);
         _loc3_.invalidate();
      }
      
      private function convertSecondsToTime(param1:int) : String
      {
         var _loc2_:int = Math.floor(param1 / 60 / 60);
         var _loc4_:int = Math.floor((param1 - _loc2_ * 60 * 60) / 60);
         var _loc3_:int = param1 - _loc2_ * 60 * 60 - _loc4_ * 60;
         var _loc5_:String = "";
         if(_loc2_ > 0)
         {
            _loc5_ = _loc2_ + ":";
         }
         _loc5_ = _loc4_ < 10 ? _loc5_ + "0" + _loc4_ : _loc5_ + _loc4_;
         _loc5_ = _loc5_ + ":";
         return _loc3_ < 10 ? _loc5_ + "0" + _loc3_ : _loc5_ + _loc3_;
      }
      
      private function activeThumbListEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:Point = null;
         var _loc5_:int = 0;
         var _loc4_:Effect = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = new Point(WindowMouseEvent(param1).localX,WindowMouseEvent(param1).localY);
            _loc5_ = _SafeStr_6061.resolveIndexFromImageLocation(_loc3_);
            _loc4_ = _SafeStr_4570.getItemInIndex(_loc5_,1);
            if(_loc4_ != null)
            {
               _SafeStr_4570.toggleEffectSelected(_loc4_.type);
            }
         }
      }
      
      private function inactiveThumbListEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:Point = null;
         var _loc5_:int = 0;
         var _loc4_:Effect = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = new Point(WindowMouseEvent(param1).localX,WindowMouseEvent(param1).localY);
            _loc5_ = _SafeStr_5910.resolveIndexFromImageLocation(_loc3_);
            _loc4_ = _SafeStr_4570.getItemInIndex(_loc5_,0);
            if(_loc4_ != null)
            {
               _SafeStr_4570.toggleEffectSelected(_loc4_.type);
            }
         }
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:Effect = null;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "activateEffect_button")
            {
               _loc3_ = _SafeStr_4570.getSelectedEffect(0);
               if(_loc3_ != null)
               {
                  _SafeStr_4570.requestEffectActivated(_loc3_.type);
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_5910 = "_-12Y"
 * @identifier _SafeStr_6061 = "_-Lm"
 */
