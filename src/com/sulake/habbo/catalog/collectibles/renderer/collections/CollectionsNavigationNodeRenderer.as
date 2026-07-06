package com.sulake.habbo.catalog.collectibles.renderer.collections
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.tabs.CollectionsTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4484;
   
   public class CollectionsNavigationNodeRenderer implements _SafeCls_47
   {
      
      private var _SafeStr_4908:CollectionsTab;
      
      private var _SafeStr_4700:_SafeCls_4484;
      
      private var _window:_SafeCls_1828;
      
      private var _active:Boolean;
      
      private var _itemNormalColor:uint;
      
      private var _itemSelectedEtchingColor:uint;
      
      private var _SafeStr_5943:Boolean = false;
      
      public function CollectionsNavigationNodeRenderer(param1:CollectionsTab, param2:_SafeCls_4484)
      {
         super();
         _SafeStr_4908 = param1;
         _SafeStr_4700 = param2;
         createWindow();
      }
      
      private function createWindow() : void
      {
         _window = _SafeStr_4908.navigationItemTemplate.clone() as _SafeCls_1828;
         var _loc1_:ITextWindow = _window.findChildByTag("ITEM_TITLE") as ITextWindow;
         if(_loc1_ != null)
         {
            _loc1_.caption = _SafeStr_4908.controller.localizationManager.getLocalization("collectibles.set." + _SafeStr_4700.collectionId,nftCollection.collectionName);
            _itemNormalColor = _loc1_.textColor;
            _itemSelectedEtchingColor = _loc1_.etchingColor;
         }
         var _loc2_:_SafeCls_1728 = _window.findChildByTag("SELECTION_HILIGHT");
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
         setProgressLook(false);
         _window.addEventListener("WME_CLICK",onButtonClicked);
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
      }
      
      private function setProgressLook(param1:Boolean = false) : void
      {
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         var _loc2_:int = _SafeStr_4700.collectedItemCount;
         var _loc3_:int = _SafeStr_4700.totalItemCount;
         progressContainer.visible = _loc2_ > 0 && param1;
         progressColorHint.visible = _loc2_ > 0;
         if(_loc2_ > 0)
         {
            _loc4_ = _SafeCls_4508.getColor(_loc2_,_loc3_);
            progressColorHint.color = _loc4_ | 0xFF000000;
            if(param1)
            {
               _loc5_ = _SafeStr_4700.collectedItemCount * 100 / _SafeStr_4700.totalItemCount;
               progressColor.color = _loc4_;
               progressText.caption = _loc5_ + "%";
            }
         }
      }
      
      public function get nftCollection() : _SafeCls_4484
      {
         return _SafeStr_4700;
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
         setProgressLook(_SafeStr_5943);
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
      
      private function get progressContainer() : _SafeCls_1828
      {
         return _SafeCls_1828(_window.findChildByName("progress_container"));
      }
      
      private function get progressColor() : _SafeCls_2254
      {
         return _SafeCls_2254(progressContainer.getChildByName("progress_color"));
      }
      
      private function get progressText() : ITextWindow
      {
         return ITextWindow(progressContainer.getChildByName("progress_text"));
      }
      
      private function get progressColorHint() : _SafeCls_1828
      {
         return _SafeCls_1828(_window.findChildByName("progress_color_hint"));
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4908.activateCollection(this);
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_4484 = "_-81z"
 * @identifier _SafeCls_4508 = "_-C19"
 * @identifier _SafeStr_4700 = "_-P2v"
 * @identifier _SafeStr_4908 = "_-Lz"
 * @identifier _SafeStr_5943 = "_-wi"
 */
