package
{
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window._SafeCls_62;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.INotifyWindow;
   import com.sulake.core.window.components.IRadioButtonSelectionWindow;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScalerWindow;
   import com.sulake.core.window.components.IScrollableWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorListWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContentWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components.IToolBarWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1934;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_1937;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1770;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.components._SafeCls_2043;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.components._SafeCls_2326;
   import com.sulake.core.window.components._SafeCls_1906;
   import com.sulake.core.window.enum._SafeCls_2144;
   import com.sulake.core.window.enum._SafeCls_2034;
   import com.sulake.core.window.enum._SafeCls_1948;
   import com.sulake.core.window.enum._SafeCls_1925;
   import com.sulake.core.window.enum._SafeCls_2106;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMessage;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.IMargins;
   import com.sulake.iid.IIDCoreWindowManager;
   
   [SecureSWF(rename="false")]
   public class ICoreWindowFrameworkLib
   {
      
      public static var IIDCoreWindowManager:Class = com.sulake.iid.IIDCoreWindowManager;
      
      public static var _SafeCls_62:Class = com.sulake.core.window._SafeCls_62;
      
      public static var _SafeCls_1728:Class = com.sulake.core.window._SafeCls_1728;
      
      public static var _SafeCls_1828:Class = com.sulake.core.window._SafeCls_1828;
      
      public static var _SafeCls_1954:Class = com.sulake.core.window._SafeCls_1954;
      
      public static var _SafeCls_2326:Class = com.sulake.core.window.components._SafeCls_2326;
      
      public static var _SafeCls_2133:Class = com.sulake.core.window.components._SafeCls_2133;
      
      public static var _SafeCls_2254:Class = com.sulake.core.window.components._SafeCls_2254;
      
      public static var _SafeCls_2013:Class = com.sulake.core.window.components._SafeCls_2013;
      
      public static var _SafeCls_1934:Class = com.sulake.core.window.components._SafeCls_1934;
      
      public static var _SafeCls_1857:Class = com.sulake.core.window.components._SafeCls_1857;
      
      public static var _SafeCls_2168:Class = com.sulake.core.window.components._SafeCls_2168;
      
      public static var _SafeCls_1829:Class = com.sulake.core.window.components._SafeCls_1829;
      
      public static var _SafeCls_1729:Class = com.sulake.core.window.components._SafeCls_1729;
      
      public static var _SafeCls_1937:Class = com.sulake.core.window.components._SafeCls_1937;
      
      public static var _SafeStr_10277:Class = _SafeCls_2043;
      
      public static var _SafeCls_2308:Class = com.sulake.core.window.components._SafeCls_2308;
      
      public static var _SafeCls_2110:Class = com.sulake.core.window.components._SafeCls_2110;
      
      public static var _SafeCls_1906:Class = com.sulake.core.window.components._SafeCls_1906;
      
      public static var IIconWindow:Class = com.sulake.core.window.components.IIconWindow;
      
      public static var IInteractiveWindow:Class = com.sulake.core.window.components.IInteractiveWindow;
      
      public static var IItemGridWindow:Class = com.sulake.core.window.components.IItemGridWindow;
      
      public static var IItemListWindow:Class = com.sulake.core.window.components.IItemListWindow;
      
      public static var INotifyWindow:Class = com.sulake.core.window.components.INotifyWindow;
      
      public static var _SafeCls_1770:Class = com.sulake.core.window.components._SafeCls_1770;
      
      public static var IRadioButtonSelectionWindow:Class = com.sulake.core.window.components.IRadioButtonSelectionWindow;
      
      public static var IRadioButtonWindow:Class = com.sulake.core.window.components.IRadioButtonWindow;
      
      public static var IRegionWindow:Class = com.sulake.core.window.components.IRegionWindow;
      
      public static var IScalerWindow:Class = com.sulake.core.window.components.IScalerWindow;
      
      public static var IScrollableWindow:Class = com.sulake.core.window.components.IScrollableWindow;
      
      public static var IScrollbarWindow:Class = com.sulake.core.window.components.IScrollbarWindow;
      
      public static var ISelectableWindow:Class = com.sulake.core.window.components.ISelectableWindow;
      
      public static var ISelectorWindow:Class = com.sulake.core.window.components.ISelectorWindow;
      
      public static var ITabButtonWindow:Class = com.sulake.core.window.components.ITabButtonWindow;
      
      public static var ITabContentWindow:Class = com.sulake.core.window.components.ITabContentWindow;
      
      public static var ITabContextWindow:Class = com.sulake.core.window.components.ITabContextWindow;
      
      public static var ISelectorListWindow:Class = com.sulake.core.window.components.ISelectorListWindow;
      
      public static var ITextFieldWindow:Class = com.sulake.core.window.components.ITextFieldWindow;
      
      public static var ITextWindow:Class = com.sulake.core.window.components.ITextWindow;
      
      public static var IToolBarWindow:Class = com.sulake.core.window.components.IToolBarWindow;
      
      public static var _SafeCls_2144:Class = com.sulake.core.window.enum._SafeCls_2144;
      
      public static var _SafeCls_1925:Class = com.sulake.core.window.enum._SafeCls_1925;
      
      public static var _SafeCls_1948:Class = com.sulake.core.window.enum._SafeCls_1948;
      
      public static var _SafeCls_2034:Class = com.sulake.core.window.enum._SafeCls_2034;
      
      public static var _SafeCls_2106:Class = com.sulake.core.window.enum._SafeCls_2106;
      
      public static var _SafeCls_1884:Class = com.sulake.core.window.events._SafeCls_1884;
      
      public static var WindowKeyboardEvent:Class = com.sulake.core.window.events.WindowKeyboardEvent;
      
      public static var WindowMessage:Class = com.sulake.core.window.events.WindowMessage;
      
      public static var WindowMouseEvent:Class = com.sulake.core.window.events.WindowMouseEvent;
      
      public static var IMargins:Class = com.sulake.core.window.utils.IMargins;
      
      public function ICoreWindowFrameworkLib()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_62 = "_-nD"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1770 = "_-S17"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1906 = "_-n"
 * @identifier _SafeCls_1925 = "_-I2b"
 * @identifier _SafeCls_1934 = "_-BQ"
 * @identifier _SafeCls_1937 = "_-E6"
 * @identifier _SafeCls_1948 = "_-H2v"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2034 = "_-G1I"
 * @identifier _SafeCls_2043 = "_-X1y"
 * @identifier _SafeCls_2106 = "_-cX"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2144 = "_-22"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2326 = "_-f8"
 * @identifier _SafeStr_10277 = "_-K1X"
 */
