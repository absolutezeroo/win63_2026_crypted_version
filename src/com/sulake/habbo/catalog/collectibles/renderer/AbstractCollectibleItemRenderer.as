package com.sulake.habbo.catalog.collectibles.renderer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectibleProductPreviewer;
   
   public class AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_4593:CollectiblesController;
      
      private var _SafeStr_4718:IRenderableCollectibleItem;
      
      private var _SafeStr_5766:_SafeCls_1828;
      
      private var _SafeStr_6819:CollectibleProductPreviewer;
      
      private var _active:Boolean = false;
      
      private var _SafeStr_5943:Boolean = false;
      
      public function AbstractCollectibleItemRenderer(param1:CollectiblesController, param2:IRenderableCollectibleItem, param3:_SafeCls_1828)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4718 = param2;
         _SafeStr_5766 = param3;
         _SafeStr_5766.addEventListener("WME_CLICK",onClick);
         _SafeStr_5766.addEventListener("WME_OVER",onOver);
         _SafeStr_5766.addEventListener("WME_OUT",onOut);
         _SafeStr_6819 = new CollectibleProductPreviewer(bitmapWindow,badgeImageWindow,petImageWindow,unknownImageWindow);
         _SafeStr_4593.previewIcon(_SafeStr_4718,_SafeStr_6819);
         updateVisuals();
         updateColoring();
      }
      
      public function updateVisuals() : void
      {
      }
      
      protected function onClick(param1:WindowMouseEvent) : void
      {
      }
      
      private function updateColoring() : void
      {
         var _loc2_:Object = isComplete ? completeColoring() : incompleteColoring();
         var _loc1_:Object = _SafeStr_5943 ? _loc2_.hovered : (_active ? _loc2_.active : _loc2_.normal);
         borderOutline.color = _loc1_.outline;
         borderBackground.color = _loc1_.background;
      }
      
      protected function incompleteColoring() : Object
      {
         return {
            "active":{
               "background":15132390,
               "outline":16777215
            },
            "hovered":{
               "background":14409183,
               "outline":16119544
            },
            "normal":{
               "background":13159891,
               "outline":9412017
            }
         };
      }
      
      protected function completeColoring() : Object
      {
         return {
            "active":{
               "background":14872032,
               "outline":16777215
            },
            "hovered":{
               "background":14346200,
               "outline":16119544
            },
            "normal":{
               "background":13820623,
               "outline":8823170
            }
         };
      }
      
      protected function get isComplete() : Boolean
      {
         return _SafeStr_4718.amount > 0;
      }
      
      public function activate() : void
      {
         _active = true;
         updateColoring();
      }
      
      public function deactivate() : void
      {
         _active = false;
         updateColoring();
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateColoring();
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateColoring();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5766)
         {
            _SafeStr_5766.dispose();
            _SafeStr_5766 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get renderableItem() : IRenderableCollectibleItem
      {
         return _SafeStr_4718;
      }
      
      public function get container() : _SafeCls_1828
      {
         return _SafeStr_5766;
      }
      
      protected function get borderOutline() : _SafeCls_2254
      {
         return null;
      }
      
      protected function get borderBackground() : _SafeCls_2254
      {
         return null;
      }
      
      protected function get amountText() : ITextWindow
      {
         return null;
      }
      
      protected function get amountTextBorder() : _SafeCls_2254
      {
         return null;
      }
      
      protected function get bitmapWindow() : _SafeCls_2133
      {
         return null;
      }
      
      protected function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return null;
      }
      
      protected function get badgeImageWindow() : _SafeCls_2270
      {
         return null;
      }
      
      protected function get petImageWindow() : _SafeCls_2270
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_5766 = "_-La"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6819 = "_-V1S"
 */
