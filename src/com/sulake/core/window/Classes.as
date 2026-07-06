package com.sulake.core.window
{
   import com.sulake.core.window.components.*;
   import flash.utils.Dictionary;
   
   public class Classes
   {
      
      protected static var _SafeStr_4560:Dictionary;
      
      public function Classes()
      {
         super();
      }
      
      public static function init() : void
      {
         if(!_SafeStr_4560)
         {
            _SafeStr_4560 = new Dictionary();
            _SafeStr_4560[0] = WindowController;
            _SafeStr_4560[40] = ActivatorController;
            _SafeStr_4560[2] = BackgroundController;
            _SafeStr_4560[30] = BorderController;
            _SafeStr_4560[17] = BoxSizerController;
            _SafeStr_4560[45] = BubbleController;
            _SafeStr_4560[46] = WindowController;
            _SafeStr_4560[47] = WindowController;
            _SafeStr_4560[48] = WindowController;
            _SafeStr_4560[49] = WindowController;
            _SafeStr_4560[60] = ButtonController;
            _SafeStr_4560[61] = ButtonController;
            _SafeStr_4560[67] = SelectableButtonController;
            _SafeStr_4560[68] = SelectableButtonController;
            _SafeStr_4560[69] = SelectableButtonController;
            _SafeStr_4560[26] = BitmapFillController;
            _SafeStr_4560[21] = BitmapWrapperController;
            _SafeStr_4560[70] = CheckBoxController;
            _SafeStr_4560[4] = ContainerController;
            _SafeStr_4560[41] = ContainerButtonController;
            _SafeStr_4560[72] = CloseButtonController;
            _SafeStr_4560[20] = DisplayObjectWrapperController;
            _SafeStr_4560[76] = ScrollBarLiftController;
            _SafeStr_4560[102] = DropMenuController;
            _SafeStr_4560[103] = DropMenuItemController;
            _SafeStr_4560[105] = DropListController;
            _SafeStr_4560[106] = DropListItemController;
            _SafeStr_4560[15] = FormattedTextController;
            _SafeStr_4560[35] = FrameController;
            _SafeStr_4560[24] = GradientController;
            _SafeStr_4560[6] = HeaderController;
            _SafeStr_4560[11] = HTMLTextController;
            _SafeStr_4560[1] = IconController;
            _SafeStr_4560[79] = IconButtonController;
            _SafeStr_4560[50] = ItemListController;
            _SafeStr_4560[51] = ItemListController;
            _SafeStr_4560[50] = ItemListController;
            _SafeStr_4560[52] = ItemGridController;
            _SafeStr_4560[54] = ItemGridController;
            _SafeStr_4560[53] = ItemGridController;
            _SafeStr_4560[12] = TextLabelController;
            _SafeStr_4560[14] = TextLinkController;
            _SafeStr_4560[78] = PasswordFieldController;
            _SafeStr_4560[71] = RadioButtonController;
            _SafeStr_4560[5] = RegionController;
            _SafeStr_4560[120] = ScalerController;
            _SafeStr_4560[130] = ScrollBarController;
            _SafeStr_4560[131] = ScrollBarController;
            _SafeStr_4560[139] = ButtonController;
            _SafeStr_4560[137] = ButtonController;
            _SafeStr_4560[138] = ButtonController;
            _SafeStr_4560[136] = ButtonController;
            _SafeStr_4560[132] = ScrollBarLiftController;
            _SafeStr_4560[133] = ScrollBarLiftController;
            _SafeStr_4560[134] = WindowController;
            _SafeStr_4560[135] = WindowController;
            _SafeStr_4560[56] = ScrollableItemListWindow;
            _SafeStr_4560[140] = ScrollableItemGridWindow;
            _SafeStr_4560[42] = SelectorController;
            _SafeStr_4560[43] = SelectorListController;
            _SafeStr_4560[22] = ShapeController;
            _SafeStr_4560[25] = StrokeController;
            _SafeStr_4560[23] = StaticBitmapWrapperController;
            _SafeStr_4560[93] = TabButtonController;
            _SafeStr_4560[94] = TabContainerButtonController;
            _SafeStr_4560[90] = ContainerController;
            _SafeStr_4560[91] = TabContextController;
            _SafeStr_4560[92] = SelectorListController;
            _SafeStr_4560[10] = TextController;
            _SafeStr_4560[77] = TextFieldController;
            _SafeStr_4560[8] = ToolTipController;
            _SafeStr_4560[16] = WidgetWindowController;
         }
      }
      
      public static function getWindowClassByType(param1:uint) : Class
      {
         return _SafeStr_4560[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4560 = "_-922"
 */
