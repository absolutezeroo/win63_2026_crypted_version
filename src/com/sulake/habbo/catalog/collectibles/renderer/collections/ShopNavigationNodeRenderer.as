package com.sulake.habbo.catalog.collectibles.renderer.collections
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.tabs.ShopTab;
   
   public class ShopNavigationNodeRenderer implements _SafeCls_47
   {
      
      private var _SafeStr_7373:ShopTab;
      
      private var _SafeStr_4689:String;
      
      private var _window:_SafeCls_1828;
      
      private var _active:Boolean;
      
      private var _itemNormalColor:uint;
      
      private var _itemSelectedEtchingColor:uint;
      
      private var _SafeStr_5943:Boolean = false;
      
      public function ShopNavigationNodeRenderer(param1:ShopTab, param2:String)
      {
         super();
         _SafeStr_7373 = param1;
         _SafeStr_4689 = param2;
         createWindow();
      }
      
      private function createWindow() : void
      {
         _window = _SafeStr_7373.navigationItemTemplate.clone() as _SafeCls_1828;
         var _loc1_:ITextWindow = _window.findChildByTag("ITEM_TITLE") as ITextWindow;
         if(_loc1_ != null)
         {
            _loc1_.caption = _SafeStr_4689;
            _itemNormalColor = _loc1_.textColor;
            _itemSelectedEtchingColor = _loc1_.etchingColor;
         }
         var _loc2_:_SafeCls_1728 = _window.findChildByTag("SELECTION_HILIGHT");
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
         _window.addEventListener("WME_CLICK",onButtonClicked);
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function activate() : void
      {
         _active = true;
         updateLook();
      }
      
      public function deactivate() : void
      {
         _active = false;
         updateLook();
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateLook();
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateLook();
      }
      
      private function updateLook() : void
      {
         if(_active || _SafeStr_5943)
         {
            setActiveLook();
         }
         else
         {
            setInactiveLook();
         }
      }
      
      private function setInactiveLook() : void
      {
         var _loc1_:ITextWindow = null;
         var _loc2_:_SafeCls_1728 = null;
         if(_window != null)
         {
            _loc1_ = _window.findChildByTag("SELECTION_COLOR") as ITextWindow;
            if(_loc1_ != null)
            {
               _loc1_.textColor = _itemNormalColor;
               _loc1_.etchingColor = 0;
            }
            _loc2_ = _window.findChildByTag("SELECTION_HILIGHT");
            if(_loc2_ != null)
            {
               _loc2_.visible = false;
            }
         }
      }
      
      private function setActiveLook() : void
      {
         var _loc1_:ITextWindow = null;
         var _loc2_:_SafeCls_1828 = null;
         if(_window != null)
         {
            _loc1_ = _window.findChildByTag("SELECTION_COLOR") as ITextWindow;
            if(_loc1_ != null)
            {
               _loc1_.textColor = 4294967295;
               _loc1_.etchingColor = _itemSelectedEtchingColor;
            }
            _loc2_ = _window.findChildByTag("SELECTION_HILIGHT") as _SafeCls_1828;
            if(_loc2_ != null)
            {
               _loc2_.visible = true;
            }
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_7373.activateCategory(this);
      }
      
      public function dispose() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.dispose();
         _window = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_7373 = "_-51O"
 */
