package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   
   public class CellTemplate
   {
      
      private var _SafeStr_5965:IRegionWindow;
      
      private var _highlightBorderTemplate:_SafeCls_2254;
      
      private var _SafeStr_8426:ITextWindow;
      
      private var _SafeStr_8773:ITextFieldWindow;
      
      private var _SafeStr_8566:IRegionWindow;
      
      private var _SafeStr_8602:IRegionWindow;
      
      public function CellTemplate(param1:IRegionWindow)
      {
         super();
         _SafeStr_5965 = param1;
         _highlightBorderTemplate = param1.findChildByName("highlight_border") as _SafeCls_2254;
         _SafeStr_8426 = param1.findChildByName("element_text") as ITextWindow;
         _SafeStr_8773 = param1.findChildByName("element_input") as ITextFieldWindow;
         _SafeStr_8566 = param1.findChildByName("link_container") as IRegionWindow;
         _SafeStr_8602 = param1.findChildByName("extra_button") as IRegionWindow;
         _SafeStr_5965.removeChild(_SafeStr_8602);
         _SafeStr_5965.removeChild(_SafeStr_8566);
         _SafeStr_5965.removeChild(_SafeStr_8773);
         _SafeStr_5965.removeChild(_SafeStr_8426);
         _SafeStr_5965.removeChild(_highlightBorderTemplate);
      }
      
      public function clone() : IRegionWindow
      {
         return _SafeStr_5965.clone() as IRegionWindow;
      }
      
      public function createHighlightBorder(param1:_SafeCls_1828) : _SafeCls_2254
      {
         return fixAlignmentsAndAdd(_highlightBorderTemplate,param1) as _SafeCls_2254;
      }
      
      public function createElementText(param1:_SafeCls_1828) : ITextWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_8426,param1) as ITextWindow;
      }
      
      public function createElementInput(param1:_SafeCls_1828) : ITextFieldWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_8773,param1) as ITextFieldWindow;
      }
      
      public function createLinkContainer(param1:_SafeCls_1828) : IRegionWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_8566,param1) as IRegionWindow;
      }
      
      public function createExtraButton(param1:_SafeCls_1828) : IRegionWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_8602,param1) as IRegionWindow;
      }
      
      private function fixAlignmentsAndAdd(param1:_SafeCls_1728, param2:_SafeCls_1828) : _SafeCls_1728
      {
         var _loc3_:int = param2.width - _SafeStr_5965.width;
         var _loc4_:_SafeCls_1728 = param1.clone();
         var _loc5_:uint = param1.param;
         var _loc6_:int = param1.x;
         var _loc8_:int = param1.width;
         var _loc7_:uint = uint(_loc5_ & 0xC0);
         if(_loc7_ == 128)
         {
            _loc8_ += _loc3_;
         }
         else if(_loc7_ == 64)
         {
            _loc6_ += _loc3_;
         }
         else if(_loc7_ == 192)
         {
            if(param2.width < param1.width && param1.getParamFlag(16))
            {
               _loc6_ = 0;
            }
            else
            {
               _loc6_ = Math.floor(param2.width / 2) - Math.floor(_loc8_ / 2);
            }
         }
         _loc4_.x = _loc6_;
         _loc4_.width = _loc8_;
         param2.addChild(_loc4_);
         return _loc4_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_5965 = "_-D1V"
 * @identifier _SafeStr_8426 = "_-JS"
 * @identifier _SafeStr_8566 = "_-uU"
 * @identifier _SafeStr_8602 = "_-sD"
 * @identifier _SafeStr_8773 = "_-H9"
 */
