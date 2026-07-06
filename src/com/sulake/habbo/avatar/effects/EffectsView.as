package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.common._SafeCls_4089;
   
   public class EffectsView extends CategoryBaseView implements _SafeCls_4089
   {
      
      public function EffectsView(param1:_SafeCls_2660)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_4570.controller.view.getCategoryContainer("effects") as _SafeCls_1828;
            _window.visible = false;
         }
         if(_SafeStr_4570 && _SafeStr_4635 == "")
         {
            _SafeStr_4570.switchCategory("effects");
         }
         _SafeStr_4755 = true;
         updateGridView(_SafeStr_4635);
      }
      
      override public function reset() : void
      {
         updateGridView(_SafeStr_4635);
         _SafeStr_4570.selectPart(_SafeStr_4635,-1);
      }
      
      public function switchCategory(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         param1 = param1 == "" ? _SafeStr_4635 : param1;
         _SafeStr_4635 = param1;
         if(!_SafeStr_4755)
         {
            init();
         }
         updateGridView(_SafeStr_4635);
      }
      
      public function updateSelectionVisual(param1:String, param2:int, param3:Boolean) : void
      {
         AvatarEditorGridViewEffects(_SafeStr_4570.controller.view.effectsGridView).updateSelection(param2,param3);
      }
      
      public function getGridIndex(param1:int) : int
      {
         return AvatarEditorGridViewEffects(_SafeStr_4570.controller.view.effectsGridView).getGridIndex(param1);
      }
      
      override protected function updateGridView(param1:String) : void
      {
         _SafeStr_4570.controller.view.effectsGridView.initFromList(_SafeStr_4570,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_4089 = "_-a"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4635 = "_-O1R"
 * @identifier _SafeStr_4755 = "_-827"
 */
