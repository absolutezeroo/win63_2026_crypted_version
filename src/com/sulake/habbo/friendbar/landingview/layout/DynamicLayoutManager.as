package com.sulake.habbo.friendbar.landingview.layout
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Rectangle;
   
   public class DynamicLayoutManager implements _SafeCls_47
   {
      
      public static const PLACEHOLDER_NAME:String = "placeholder_dynamic_widget_slots";
      
      public static const CONTENT_AREA_START_X:int = 230;
      
      private static const NUMBER_OF_SLOTS:int = 5;
      
      private static const RESIZE_TOLERANCE_SCROLLBAR_VISIBILITY:int = 6;
      
      private static const ABSOLUTE_MINIMUM_HEIGHT:int = 360;
      
      private var _layout:WidgetContainerLayout;
      
      private var _SafeStr_4810:IItemListWindow;
      
      private var _SafeStr_6078:IItemListWindow;
      
      private var _SafeStr_5191:IItemListWindow;
      
      private var _SafeStr_7708:_SafeCls_1828;
      
      private var _SafeStr_5247:IItemListWindow;
      
      private var _SafeStr_7577:_SafeCls_1828;
      
      private var _SafeStr_4648:Vector.<_SafeCls_1828>;
      
      private var _SafeStr_8456:IItemListWindow;
      
      private var _SafeStr_8358:IItemListWindow;
      
      private var _SafeStr_9488:_SafeCls_1728;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_8934:Boolean = false;
      
      private var _SafeStr_6053:CommonWidgetSettings;
      
      private var _SafeStr_7512:int = 10;
      
      private var _SafeStr_6925:int = 50;
      
      private var _SafeStr_7501:int = 10;
      
      private var _SafeStr_10278:int = 80;
      
      private var _SafeStr_10283:int = 10;
      
      private var _SafeStr_8439:int = 60;
      
      private var _SafeStr_8413:int = -1;
      
      private var _topItemListInitialWidth:int = -1;
      
      private var _SafeStr_5267:Boolean = false;
      
      private var _SafeStr_8222:_SafeCls_1728 = null;
      
      public function DynamicLayoutManager(param1:WidgetContainerLayout, param2:CommonWidgetSettings)
      {
         var _loc5_:int = 0;
         _SafeStr_4648 = new Vector.<_SafeCls_1828>(5);
         super();
         _layout = param1;
         _SafeStr_6053 = param2;
         _window = _SafeCls_1828(_layout.landingView.getXmlWindow("dynamic_widget_grid"));
         var _loc6_:_SafeCls_1728 = _layout.window.findChildByName("placeholder_dynamic_widget_slots");
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_loc6_.parent);
         _loc3_.addChildAt(_window,_loc3_.getChildIndex(_loc6_));
         _loc3_.removeChild(_loc6_);
         _SafeStr_4810 = IItemListWindow(_window.findChildByName("widgetlist_fromtop"));
         _SafeStr_7708 = _SafeCls_1828(_window.findChildByName("center_slots_container"));
         _SafeStr_6078 = IItemListWindow(_window.findChildByName("widget_slots_center_scrollable"));
         _SafeStr_5191 = IItemListWindow(_window.findChildByName("widget_slots_center_left"));
         _SafeStr_5247 = IItemListWindow(_window.findChildByName("widget_slots_center_right"));
         _SafeStr_7577 = _SafeCls_1828(_window.findChildByName("widget_slots_right"));
         _SafeStr_8456 = IItemListWindow(_window.findChildByName("widget_slot_4_root"));
         _SafeStr_8358 = IItemListWindow(_window.findChildByName("widget_slot_5_root"));
         _SafeStr_9488 = _layout.landingView.getXmlWindow("dynamic_widget_grid_separator");
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            _SafeStr_4648[_loc5_] = _SafeCls_1828(_window.findChildByName("widget_slot_" + (_loc5_ + 1)));
            if(_SafeStr_4648[_loc5_] != null)
            {
               _SafeStr_4648[_loc5_].addEventListener("WE_RESIZED",contractCenterContainer);
            }
            _loc5_++;
         }
         var _loc7_:int = _layout.landingView.dynamicLayoutLeftPaneWidth;
         var _loc4_:int = _layout.landingView.dynamicLayoutRightPaneWidth;
         _SafeStr_5191.width = _loc7_;
         _SafeStr_5191.limits.maxWidth = _loc7_;
         _SafeStr_8456.width = _loc7_;
         _SafeStr_5247.width = _loc4_;
         _SafeStr_7577.width = _loc4_;
         _SafeStr_7577.limits.maxWidth = _loc4_;
         _SafeStr_8358.width = _loc4_;
         _SafeStr_6078.arrangeListItems();
      }
      
      public function dispose() : void
      {
         var _loc1_:int = 0;
         if(!disposed)
         {
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               if(_SafeStr_4648[_loc1_])
               {
                  _SafeStr_4648[_loc1_].dispose();
               }
               _SafeStr_4648[_loc1_] = null;
               _loc1_++;
            }
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _layout = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _layout == null;
      }
      
      public function getDynamicSlotContainer(param1:int) : _SafeCls_1828
      {
         return _SafeStr_4648[param1];
      }
      
      public function enableSeparator(param1:int, param2:String) : void
      {
         var _loc3_:IItemListWindow = null;
         var _loc4_:ITextWindow = null;
         switch(param1 - 4)
         {
            case 0:
               _loc3_ = _SafeStr_8456;
               break;
            case 1:
               _loc3_ = _SafeStr_8358;
               break;
            default:
               _loc3_ = null;
         }
         if(_loc3_)
         {
            if(_loc3_.numListItems < 2)
            {
               _loc3_.addListItemAt(_SafeStr_9488.clone(),0);
            }
            _loc4_ = ITextWindow(IItemListWindow(_loc3_.getListItemAt(0)).getListItemByName("separator_title"));
            _loc4_.caption = "${" + param2 + "}";
            if(_SafeStr_6053 != null)
            {
               if(_SafeStr_6053.isTextColorSet)
               {
                  _loc4_.textColor = _SafeStr_6053.textColor;
               }
               if(_SafeStr_6053.isEtchingColorSet)
               {
                  _loc4_.etchingColor = _SafeStr_6053.etchingColor;
               }
               if(_SafeStr_6053.isEtchingPositionSet)
               {
                  _loc4_.etchingPosition = _SafeStr_6053.etchingPosition;
               }
            }
         }
      }
      
      private function isSlotOccupied(param1:int) : Boolean
      {
         return _SafeStr_4648[param1].numChildren > 0;
      }
      
      public function resizeTo(param1:int, param2:int) : void
      {
         _SafeStr_4810.height = Math.min(param2,topItemListInitialHeight);
         _SafeStr_4810.height = Math.max(360,_SafeStr_4810.height);
         _SafeStr_4810.width = Math.min(param1,topItemListInitialWidth);
         applyVerticalSize();
      }
      
      public function get topItemListInitialHeight() : int
      {
         if(_SafeStr_8413 == -1)
         {
            _SafeStr_8413 = _SafeStr_4810.height;
         }
         return _SafeStr_8413;
      }
      
      public function get topItemListInitialWidth() : int
      {
         if(_topItemListInitialWidth == -1)
         {
            _topItemListInitialWidth = _SafeStr_4810.width;
         }
         return _topItemListInitialWidth;
      }
      
      private function applyVerticalSize() : void
      {
         var _loc1_:int = 0;
         clearEmptySlotsForSpace();
         alignTopWidgetRow();
         alignBottomWidgetRow();
         resetToMaximumSpacing();
         setVerticalSpacing(topItemListContentHeight - _SafeStr_4810.height);
         contractCenterContainer();
         setHorizontalSpacing();
         if(!_SafeStr_5267)
         {
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               if(_SafeStr_4648[_loc1_] != null)
               {
                  _SafeStr_4648[_loc1_].addEventListener("WE_RESIZED",updateLayout);
               }
               _loc1_++;
            }
         }
         _SafeStr_5267 = true;
         _SafeStr_8222 = null;
      }
      
      private function updateLayout(param1:_SafeCls_1884 = null) : void
      {
         if(_SafeStr_8222 == null)
         {
            _SafeStr_8222 = param1.window;
            applyVerticalSize();
         }
      }
      
      private function clearEmptySlotsForSpace() : void
      {
         var _loc1_:int = 0;
         if(!isSlotOccupied(0))
         {
            _SafeStr_4648[0].height = 0;
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            if(!isSlotOccupied(_loc1_))
            {
               _SafeStr_4648[_loc1_].height = 1;
            }
            _loc1_++;
         }
      }
      
      private function alignBottomWidgetRow() : void
      {
         var _loc1_:int = 0;
         if(isSlotOccupied(3) || isSlotOccupied(4))
         {
            _loc1_ = Math.max(_SafeStr_4648[3].height,_SafeStr_4648[4].height);
            _SafeStr_4648[3].height = _loc1_;
            _SafeStr_4648[4].height = _loc1_;
            if(isSlotOccupied(3))
            {
               _SafeStr_4648[3].getChildAt(0).y = 0;
               _SafeStr_4648[3].width = _layout.landingView.dynamicLayoutLeftPaneWidth;
            }
            if(isSlotOccupied(4))
            {
               _SafeStr_4648[4].getChildAt(0).y = 0;
               _SafeStr_4648[4].width = _layout.landingView.dynamicLayoutRightPaneWidth;
            }
         }
      }
      
      private function alignTopWidgetRow() : int
      {
         var _loc1_:int = 0;
         if(isSlotOccupied(1) || isSlotOccupied(2))
         {
            if(!_SafeStr_8934)
            {
               _loc1_ = Math.max(_SafeStr_4648[1].height,_SafeStr_4648[2].height);
               _SafeStr_4648[1].height = _loc1_;
               _SafeStr_4648[2].height = _loc1_;
            }
            if(isSlotOccupied(1))
            {
               _SafeStr_4648[1].getChildAt(0).y = 0;
               _SafeStr_4648[1].width = _layout.landingView.dynamicLayoutLeftPaneWidth;
            }
            if(isSlotOccupied(2))
            {
               _SafeStr_4648[2].getChildAt(0).y = 0;
               _SafeStr_4648[2].width = _layout.landingView.dynamicLayoutRightPaneWidth;
            }
         }
         return _loc1_;
      }
      
      private function setHorizontalSpacing() : void
      {
         var _loc1_:int = _topItemListInitialWidth - _SafeStr_4810.width;
         if(_loc1_ > _SafeStr_8439 - _SafeStr_10283)
         {
            _SafeStr_6078.spacing = _SafeStr_10283;
         }
         else
         {
            _SafeStr_6078.spacing = Math.min(_SafeStr_8439,_SafeStr_8439 - _loc1_);
         }
      }
      
      private function setVerticalSpacing(param1:int) : void
      {
         var _loc2_:int = _SafeStr_6925 - _SafeStr_7512;
         var _loc3_:int = _SafeStr_10278 - _SafeStr_7501;
         param1 += _SafeStr_7512 + _SafeStr_7501;
         if(param1 <= 0)
         {
            _SafeStr_4810.spacing = _SafeStr_7501;
            _SafeStr_5191.spacing = _SafeStr_6925;
            _SafeStr_5247.spacing = _SafeStr_6925;
         }
         else if(param1 < _loc2_)
         {
            _SafeStr_4810.spacing = _SafeStr_7501;
            _SafeStr_5191.spacing = _SafeStr_6925 - param1;
            _SafeStr_5247.spacing = _SafeStr_6925 - param1;
         }
         else if(param1 < _loc2_ + _loc3_)
         {
            _SafeStr_4810.spacing = _SafeStr_7501;
            _SafeStr_5191.spacing = _SafeStr_7512;
            _SafeStr_5247.spacing = _SafeStr_7512;
         }
         else
         {
            _SafeStr_4810.spacing = _SafeStr_7501;
            _SafeStr_5191.spacing = _SafeStr_7512;
            _SafeStr_5247.spacing = _SafeStr_7512;
         }
      }
      
      private function resetToMaximumSpacing() : void
      {
         _SafeStr_6078.spacing = _SafeStr_8439;
         _SafeStr_5191.spacing = _SafeStr_6925;
         _SafeStr_5247.spacing = _SafeStr_6925;
         _SafeStr_4810.spacing = _SafeStr_10278;
         _SafeStr_5191.invalidate();
         _SafeStr_5247.invalidate();
         _SafeStr_6078.invalidate();
         _SafeStr_4810.invalidate();
         _SafeStr_7708.invalidate();
      }
      
      private function get topItemListContentHeight() : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_4810.numListItems)
         {
            _loc2_ = _SafeStr_4810.getListItemAt(_loc3_).height;
            _loc1_ += _loc2_;
            if(_loc3_ > 0)
            {
               _loc1_ += _SafeStr_4810.spacing;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function contractCenterContainer(param1:_SafeCls_1884 = null) : void
      {
         if(param1 != null && !_SafeStr_5267)
         {
            return;
         }
         _SafeStr_5191.invalidate();
         _SafeStr_5247.invalidate();
         _SafeStr_6078.height = Math.max(_SafeStr_5191.height,_SafeStr_5247.height);
         _SafeStr_7708.height = Math.max(_SafeStr_5191.height,_SafeStr_5247.height);
      }
      
      public function set ignoreBottomRightSlot(param1:Boolean) : void
      {
         _SafeStr_8934 = param1;
      }
      
      private function logFinalPositions() : void
      {
         var _loc2_:int = 0;
         _SafeCls_51.log("***** Final positions *****");
         var _loc1_:Rectangle = new Rectangle();
         _window.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("Window rect\t\t\t\t\t\t: " + _loc1_);
         _SafeStr_4810.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("All items list rect\t\t\t\t: " + _loc1_);
         _SafeStr_7708.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("Center container itemlist rect\t: " + _loc1_);
         _SafeStr_6078.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("Center itemlist rect\t\t\t: " + _loc1_);
         _SafeStr_5191.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("Left pane itemlist rect\t\t\t: " + _loc1_);
         _SafeStr_5247.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("Right pane itemlist rect\t\t: " + _loc1_);
         _SafeStr_7577.getGlobalRectangle(_loc1_);
         _SafeCls_51.log("Right pane container rect\t\t: " + _loc1_);
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _SafeStr_4648[_loc2_].getGlobalRectangle(_loc1_);
            _SafeCls_51.log("Slot " + _loc2_ + " rect\t\t\t    : " + _loc1_);
            _loc2_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4648 = "_-Id"
 * @identifier _SafeStr_4810 = "_-25"
 * @identifier _SafeStr_5191 = "_-JA"
 * @identifier _SafeStr_5247 = "_-v1d"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_6053 = "_-31O"
 * @identifier _SafeStr_6078 = "_-d1D"
 * @identifier _SafeStr_6925 = "_-z9"
 * @identifier _SafeStr_7501 = "_-8r"
 * @identifier _SafeStr_7512 = "_-421"
 * @identifier _SafeStr_7577 = "_-u1V"
 * @identifier _SafeStr_7708 = "_-Fz"
 * @identifier _SafeStr_8222 = "_-p1n"
 * @identifier _SafeStr_8358 = "_-j1G"
 * @identifier _SafeStr_8413 = "_-82E"
 * @identifier _SafeStr_8439 = "_-tO"
 * @identifier _SafeStr_8456 = "_-U1Q"
 * @identifier _SafeStr_8934 = "_-J2m"
 * @identifier _SafeStr_9488 = "_-A2H"
 * @identifier _SafeStr_10278 = "_-C2r"
 * @identifier _SafeStr_10283 = "_-qi"
 */
