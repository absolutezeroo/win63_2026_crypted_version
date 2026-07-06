package com.sulake.habbo.roomevents.wired_setup.uibuilder.styles
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class WiredStyle
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      public function WiredStyle(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
      }
      
      protected function get styleTemplate() : _SafeCls_1828
      {
         return null;
      }
      
      public function get radioButtonSpacing() : int
      {
         return 0;
      }
      
      public function get checkboxSpacing() : int
      {
         return 0;
      }
      
      public function get checkboxYOffset() : int
      {
         return 0;
      }
      
      public function get radioButtonYOffset() : int
      {
         return 0;
      }
      
      public function get namedTextYOffset() : int
      {
         return 0;
      }
      
      public function get namedInputOffset() : int
      {
         return 0;
      }
      
      public function get namedDropdownOffset() : int
      {
         return 0;
      }
      
      public function get genericHorizontalSpacing() : int
      {
         return 0;
      }
      
      public function get genericVerticalSpacing() : int
      {
         return 0;
      }
      
      public function get sectionSpacing() : int
      {
         return 0;
      }
      
      public function get sectionLeftRightMargin() : int
      {
         return 0;
      }
      
      public function get headerMargin() : int
      {
         return 0;
      }
      
      public function get headerBottomMarginWithLink() : int
      {
         return 0;
      }
      
      public function get headerNameFontSize() : int
      {
         return 0;
      }
      
      public function get frameColor() : uint
      {
         return 0;
      }
      
      public function get backgroundColor() : uint
      {
         return 0;
      }
      
      public function get advancedBackgroundColor() : uint
      {
         return 0;
      }
      
      public function get yellowTextColor() : uint
      {
         return 0;
      }
      
      public function get softTextColor() : uint
      {
         return 0;
      }
      
      public function get redTextColor() : uint
      {
         return 0;
      }
      
      public function get minimumOptionHeight() : int
      {
         return 0;
      }
      
      public function get minimumOptionSpacing() : int
      {
         return 0;
      }
      
      public function get optionExtraUnderSpacing() : int
      {
         return 0;
      }
      
      public function get optionExtraUnderLeftMargin() : int
      {
         return 0;
      }
      
      public function get LRContainerMargin() : int
      {
         return 0;
      }
      
      public function get LRContainerSpacing() : int
      {
         return 0;
      }
      
      public function get LRContainerTopBottomPadding() : int
      {
         return 0;
      }
      
      public function get inputSourceListMinHeight() : int
      {
         return 0;
      }
      
      public function get buttonRowSpacing() : int
      {
         return 0;
      }
      
      public function get menuRightOffset() : int
      {
         return 0;
      }
      
      public function get verticalSplitterColor() : uint
      {
         return 0;
      }
      
      public function get name() : String
      {
         return "";
      }
      
      public function get isVolter() : Boolean
      {
         return false;
      }
      
      public function get useInnerBorder() : Boolean
      {
         return false;
      }
      
      public function get containerButtonPaddingTop() : int
      {
         return 0;
      }
      
      public function get containerButtonPaddingLeft() : int
      {
         return 0;
      }
      
      public function get paddedSectionTop() : int
      {
         return 0;
      }
      
      public function get paddedSectionLeft() : int
      {
         return 0;
      }
      
      public function createSplitterView() : _SafeCls_1828
      {
         return recreateElement("ruler_view") as _SafeCls_1828;
      }
      
      public function createSplitterVerticalView() : _SafeCls_1828
      {
         return recreateElement("ruler_view_vertical") as _SafeCls_1828;
      }
      
      public function createTextView(param1:Boolean = true) : ITextWindow
      {
         return recreateElement(param1 ? "text_bold_view" : "text_view") as ITextWindow;
      }
      
      public function createHtmlView() : _SafeCls_2117
      {
         return recreateElement("text_html") as _SafeCls_2117;
      }
      
      public function createTextInputView() : _SafeCls_1728
      {
         return recreateElement("input_template") as _SafeCls_1728;
      }
      
      public function createCheckboxView() : _SafeCls_1857
      {
         return recreateElement("checkbox_view") as _SafeCls_1857;
      }
      
      public function createRadioButtonView() : IRadioButtonWindow
      {
         return recreateElement("radiobutton_view") as IRadioButtonWindow;
      }
      
      public function createExpandCollapseSectionRegion() : IRegionWindow
      {
         return recreateElement("expand_collapse_region") as IRegionWindow;
      }
      
      public function createSourceTypeSelector() : IItemListWindow
      {
         return recreateElement("sourcetype_selector_view") as IItemListWindow;
      }
      
      public function createDropdown() : _SafeCls_2308
      {
         return recreateElement("dropdown_view") as _SafeCls_2308;
      }
      
      public function createSlider() : _SafeCls_1828
      {
         return recreateElement("slider") as _SafeCls_1828;
      }
      
      public function createButton() : _SafeCls_2013
      {
         return recreateElement("button") as _SafeCls_2013;
      }
      
      public function createAssetButton() : _SafeCls_2168
      {
         return recreateElement("asset_button") as _SafeCls_2168;
      }
      
      public function createIconButton(param1:String) : _SafeCls_1728
      {
         return recreateElement("iconbutton_" + param1);
      }
      
      public function createMiniButton() : _SafeCls_1728
      {
         return recreateElement("mini_button_view");
      }
      
      public function createFrame() : _SafeCls_2110
      {
         return recreateElement("frame") as _SafeCls_2110;
      }
      
      public function createQuickMenu() : _SafeCls_1828
      {
         return recreateElement("quick_menu") as _SafeCls_1828;
      }
      
      public function createInnerBorder() : _SafeCls_2254
      {
         return recreateElement("inner_border") as _SafeCls_2254;
      }
      
      public function createBorder() : _SafeCls_2254
      {
         return recreateElement("border") as _SafeCls_2254;
      }
      
      public function createContainerButton() : _SafeCls_2168
      {
         return recreateElement("container_button") as _SafeCls_2168;
      }
      
      private function recreateElement(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = styleTemplate.findChildByName(param1);
         _loc2_ = _loc2_.clone();
         _loc2_.visible = true;
         return _loc2_;
      }
      
      public function createTradeRequirementRule() : _SafeCls_2254
      {
         return recreateElement("requirement_rule") as _SafeCls_2254;
      }
      
      public function createProductIconPreviewer() : _SafeCls_2254
      {
         return recreateElement("product_icon_previewer") as _SafeCls_2254;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2308 = "_-Q1V"
 */
