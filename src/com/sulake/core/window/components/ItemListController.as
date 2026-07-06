package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.iterators.ItemListIterator;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.utils.IInputProcessorRoot;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils.SmoothScroller;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ItemListController extends WindowController implements IItemListWindow, IInputProcessorRoot
   {
      
      private var _SafeStr_8532:Boolean = false;
      
      protected var _SafeStr_5315:Number = 0;
      
      protected var _SafeStr_5295:Number = 0;
      
      protected var _scrollAreaWidth:Number = 0;
      
      protected var _SafeStr_4693:Number = 0;
      
      protected var _container:_SafeCls_1828;
      
      protected var _SafeStr_7653:Boolean = false;
      
      protected var _SafeStr_4964:Boolean = false;
      
      protected var _SafeStr_5124:int;
      
      protected var _SafeStr_5024:Boolean = false;
      
      protected var _arrangeListItems:Boolean;
      
      protected var _scaleToFitItems:Boolean;
      
      protected var _resizeOnItemUpdate:Boolean;
      
      protected var _inverseResizeOnItemUpdate:Boolean;
      
      protected var _SafeStr_5632:SmoothScroller;
      
      protected var _SafeStr_5532:SmoothScroller;
      
      public function ItemListController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         _SafeStr_5024 = param2 == 51;
         var _loc12_:IThemeManager = param5.getWindowFactory().getThemeManager();
         _SafeStr_5124 = int(_loc12_.getPropertyDefaults(param3)._SafeStr_4547("spacing").value);
         _arrangeListItems = _loc12_.getPropertyDefaults(param3)._SafeStr_4547("auto_arrange_items").value;
         _scaleToFitItems = _loc12_.getPropertyDefaults(param3)._SafeStr_4547("scale_to_fit_items").value;
         _resizeOnItemUpdate = _loc12_.getPropertyDefaults(param3)._SafeStr_4547("resize_on_item_update").value;
         _inverseResizeOnItemUpdate = _loc12_.getPropertyDefaults(param3)._SafeStr_4547("inverse_resize_on_item_update").value;
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_4832 = _background || !testParamFlag(16);
         _container = _context.create("_CONTAINER","",4,0,0x10 | 0 | 0,new Rectangle(0,0,width,height),null,this,0,null,"",["_INTERNAL","_EXCLUDE"]) as _SafeCls_1828;
         _container.addEventListener("WE_RESIZED",containerEventHandler);
         _container.addEventListener("WE_CHILD_REMOVED",containerEventHandler);
         _container.addEventListener("WE_CHILD_RESIZED",containerEventHandler);
         _container.addEventListener("WE_CHILD_VISIBILITY",containerEventHandler);
         _container.addEventListener("WE_CHILD_RELOCATED",containerEventHandler);
         _container.clipping = clipping;
         resizeOnItemUpdate = _resizeOnItemUpdate;
      }
      
      public function get spacing() : int
      {
         return _SafeStr_5124;
      }
      
      public function set spacing(param1:int) : void
      {
         if(param1 != _SafeStr_5124)
         {
            _SafeStr_5124 = param1;
            updateScrollAreaRegion();
         }
      }
      
      public function get scrollH() : Number
      {
         return _SafeStr_5315;
      }
      
      public function get scrollV() : Number
      {
         return _SafeStr_5295;
      }
      
      public function get maxScrollH() : int
      {
         return Math.max(0,_scrollAreaWidth - width);
      }
      
      public function get maxScrollV() : int
      {
         return Math.max(0,_SafeStr_4693 - height);
      }
      
      public function get isPartOfGridWindow() : Boolean
      {
         return _SafeStr_8532;
      }
      
      public function set isPartOfGridWindow(param1:Boolean) : void
      {
         _SafeStr_8532 = param1;
      }
      
      public function get scrollableWindow() : _SafeCls_1728
      {
         return this;
      }
      
      public function get visibleRegion() : Rectangle
      {
         return new Rectangle(_SafeStr_5315 * maxScrollH,_SafeStr_5295 * maxScrollV,width,height);
      }
      
      public function get scrollableRegion() : Rectangle
      {
         return _container.rectangle;
      }
      
      public function set scrollH(param1:Number) : void
      {
         setScrollH(param1,false);
      }
      
      private function setScrollH(param1:Number, param2:Boolean) : void
      {
         var _loc5_:_SafeCls_1884 = null;
         var _loc4_:Number = this.maxScrollH;
         if(!isFinite(_loc4_) || _loc4_ <= 0)
         {
            param1 = 0;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         var _loc3_:Number = param1 - _SafeStr_5315;
         if(param1 != _SafeStr_5315)
         {
            _SafeStr_5315 = param1;
            _container.x = -_SafeStr_5315 * _loc4_;
            _context.invalidate(_container,visibleRegion,1);
            if(_SafeStr_4546)
            {
               _loc5_ = _SafeCls_1884.allocate("WE_SCROLL",this,null);
               _SafeStr_4546.dispatchEvent(_loc5_);
               _loc5_.recycle();
            }
         }
         if(!param2 && _SafeStr_5632 != null && _SafeStr_5632.isScrolling)
         {
            _SafeStr_5632.adjustStartPosition(_loc3_);
         }
      }
      
      public function set scrollV(param1:Number) : void
      {
         setScrollV(param1,false);
      }
      
      private function setScrollV(param1:Number, param2:Boolean) : void
      {
         var _loc4_:_SafeCls_1884 = null;
         var _loc5_:Number = this.maxScrollV;
         if(!isFinite(_loc5_) || _loc5_ <= 0)
         {
            param1 = 0;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         var _loc3_:Number = param1 - _SafeStr_5295;
         if(param1 != _SafeStr_5295)
         {
            _SafeStr_5295 = param1;
            _container.y = -_SafeStr_5295 * _loc5_;
            _context.invalidate(_container,visibleRegion,1);
            if(_SafeStr_4546)
            {
               _loc4_ = _SafeCls_1884.allocate("WE_SCROLL",this,null);
               _SafeStr_4546.dispatchEvent(_loc4_);
               _loc4_.recycle();
            }
         }
         if(!param2 && _SafeStr_5532 != null && _SafeStr_5532.isScrolling)
         {
            _SafeStr_5532.adjustStartPosition(_loc3_);
         }
      }
      
      public function set scaleToFitItems(param1:Boolean) : void
      {
         if(_scaleToFitItems != param1)
         {
            _scaleToFitItems = param1;
            updateScrollAreaRegion();
         }
      }
      
      public function get scaleToFitItems() : Boolean
      {
         return _scaleToFitItems;
      }
      
      public function set autoArrangeItems(param1:Boolean) : void
      {
         _arrangeListItems = param1;
         updateScrollAreaRegion();
      }
      
      public function get autoArrangeItems() : Boolean
      {
         return _arrangeListItems;
      }
      
      public function set resizeOnItemUpdate(param1:Boolean) : void
      {
         _resizeOnItemUpdate = param1;
         if(_container)
         {
            if(_SafeStr_5024)
            {
               _container.setParamFlag(4194304,param1);
            }
            else
            {
               _container.setParamFlag(8388608,param1);
            }
         }
      }
      
      public function set inverseResizeOnItemUpdate(param1:Boolean) : void
      {
         if(param1 != _inverseResizeOnItemUpdate)
         {
            _inverseResizeOnItemUpdate = param1;
            if(_container)
            {
               if(_SafeStr_5024)
               {
                  _container.setParamFlag(8388608,param1);
               }
               else
               {
                  _container.setParamFlag(4194304,param1);
               }
            }
            updateScrollAreaRegion();
         }
      }
      
      public function get resizeOnItemUpdate() : Boolean
      {
         return _resizeOnItemUpdate;
      }
      
      public function get inverseResizeOnItemUpdate() : Boolean
      {
         return _inverseResizeOnItemUpdate;
      }
      
      public function get iterator() : IIterator
      {
         return new ItemListIterator(this);
      }
      
      public function get firstListItem() : _SafeCls_1728
      {
         return numListItems > 0 ? getListItemAt(0) : null;
      }
      
      public function get lastListItem() : _SafeCls_1728
      {
         return numListItems > 0 ? getListItemAt(numListItems - 1) : null;
      }
      
      override public function set clipping(param1:Boolean) : void
      {
         super.clipping = param1;
         if(_container)
         {
            _container.clipping = param1;
         }
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            _container.removeEventListener("WE_RESIZED",containerEventHandler);
            _container.removeEventListener("WE_CHILD_REMOVED",containerEventHandler);
            _container.removeEventListener("WE_CHILD_RESIZED",containerEventHandler);
            _container.removeEventListener("WE_CHILD_VISIBILITY",containerEventHandler);
            _container.removeEventListener("WE_CHILD_RELOCATED",containerEventHandler);
            if(_SafeStr_5632 != null)
            {
               _SafeStr_5632.dispose();
               _SafeStr_5632 = null;
            }
            if(_SafeStr_5532 != null)
            {
               _SafeStr_5532.dispose();
               _SafeStr_5532 = null;
            }
            super.dispose();
         }
      }
      
      override protected function cloneChildWindows(param1:WindowController) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < numListItems)
         {
            IItemListWindow(param1).addListItem(getListItemAt(_loc2_).clone());
            _loc2_++;
         }
      }
      
      public function get numListItems() : int
      {
         return _container != null ? _container.numChildren : 0;
      }
      
      public function addListItem(param1:_SafeCls_1728) : _SafeCls_1728
      {
         _SafeStr_4964 = true;
         if(_SafeStr_5024)
         {
            param1.x = _scrollAreaWidth + (numListItems > 0 ? _SafeStr_5124 : 0);
            _scrollAreaWidth = param1.right;
            _container.width = _scrollAreaWidth;
         }
         else
         {
            if(autoArrangeItems)
            {
               param1.y = _SafeStr_4693 + (numListItems > 0 ? _SafeStr_5124 : 0);
               _SafeStr_4693 = param1.bottom;
            }
            else
            {
               _SafeStr_4693 = Math.max(_SafeStr_4693,param1.bottom);
            }
            _container.height = _SafeStr_4693;
         }
         param1 = _container.addChild(param1);
         _SafeStr_4964 = false;
         return param1;
      }
      
      public function addListItemAt(param1:_SafeCls_1728, param2:uint) : _SafeCls_1728
      {
         param1 = _container.addChildAt(param1,param2);
         updateScrollAreaRegion();
         return param1;
      }
      
      public function getListItemAt(param1:uint) : _SafeCls_1728
      {
         return _container.getChildAt(param1);
      }
      
      public function getListItemByID(param1:uint) : _SafeCls_1728
      {
         return _container.getChildByID(param1);
      }
      
      public function getListItemByName(param1:String) : _SafeCls_1728
      {
         return _container.getChildByName(param1);
      }
      
      public function getListItemByTag(param1:String) : _SafeCls_1728
      {
         return _container.getChildByTag(param1);
      }
      
      public function getListItemIndex(param1:_SafeCls_1728) : int
      {
         return _container.getChildIndex(param1);
      }
      
      public function removeListItem(param1:_SafeCls_1728) : _SafeCls_1728
      {
         param1 = _container.removeChild(param1);
         if(param1)
         {
            updateScrollAreaRegion();
         }
         return param1;
      }
      
      public function removeListItemAt(param1:int) : _SafeCls_1728
      {
         return _container.removeChildAt(param1);
      }
      
      public function setListItemIndex(param1:_SafeCls_1728, param2:int) : void
      {
         _container.setChildIndex(param1,param2);
      }
      
      public function swapListItems(param1:_SafeCls_1728, param2:_SafeCls_1728) : void
      {
         _container.swapChildren(param1,param2);
         updateScrollAreaRegion();
      }
      
      public function swapListItemsAt(param1:int, param2:int) : void
      {
         _container.swapChildrenAt(param1,param2);
         updateScrollAreaRegion();
      }
      
      public function groupListItemsWithID(param1:uint, param2:Array, param3:int = 0) : uint
      {
         return _container.groupChildrenWithID(param1,param2,param3);
      }
      
      public function groupListItemsWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         return _container.groupChildrenWithTag(param1,param2,param3);
      }
      
      public function removeListItems() : void
      {
         _SafeStr_4964 = true;
         while(numListItems > 0)
         {
            _container.removeChildAt(0);
         }
         _SafeStr_4964 = false;
         updateScrollAreaRegion();
      }
      
      public function destroyListItems() : void
      {
         _SafeStr_4964 = true;
         while(numListItems > 0)
         {
            _container.removeChildAt(0).destroy();
         }
         _SafeStr_4964 = false;
         updateScrollAreaRegion();
      }
      
      public function arrangeListItems() : void
      {
         updateScrollAreaRegion();
      }
      
      override public function populate(param1:Array) : void
      {
         WindowController(_container).populate(param1);
         updateScrollAreaRegion();
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         var _loc3_:Boolean = super.update(param1,param2);
         switch(param2.type)
         {
            case "WE_RESIZE":
               _SafeStr_7653 = true;
               break;
            case "WE_RESIZED":
               if(!_scaleToFitItems && !_inverseResizeOnItemUpdate)
               {
                  if(_SafeStr_5024)
                  {
                     _container.height = _SafeStr_4567;
                  }
                  else
                  {
                     _container.width = _SafeStr_4563;
                  }
               }
               updateScrollAreaRegion();
               _SafeStr_7653 = false;
               break;
            default:
               if(param2 is _SafeCls_1884)
               {
                  _loc3_ = process(param2 as _SafeCls_1884);
               }
         }
         return _loc3_;
      }
      
      override public function validateLocalPointIntersection(param1:Point, param2:BitmapData) : Boolean
      {
         return isInWindowBounds(param1);
      }
      
      public function process(param1:_SafeCls_1884) : Boolean
      {
         if(!(param1 is WindowMouseEvent))
         {
            return false;
         }
         switch(param1.type)
         {
            case "WME_WHEEL":
            case "WME_WHEEL_HORIZONTAL":
               if(_SafeStr_8532)
               {
                  return false;
               }
               return handleScrollWheelEvent(param1);
               break;
            default:
               return false;
         }
      }
      
      protected function get isScrollHorizontal() : Boolean
      {
         return _SafeStr_5024;
      }
      
      public function scrollWithWheel(param1:Number, param2:Boolean) : Boolean
      {
         return getSmoothScroller(param2).scrollWithWheel(param1);
      }
      
      protected function handleScrollWheelEvent(param1:_SafeCls_1884) : Boolean
      {
         return scrollWithWheel(getScrollWheelDelta(WindowMouseEvent(param1)),param1.type == "WME_WHEEL_HORIZONTAL" || Boolean(WindowMouseEvent(param1).shiftKey));
      }
      
      protected function getScrollWheelDelta(param1:WindowMouseEvent) : Number
      {
         if(param1 == null)
         {
            return 0;
         }
         return param1.type == "WME_WHEEL_HORIZONTAL" ? -param1.delta : param1.delta;
      }
      
      private function getSmoothScroller(param1:Boolean) : SmoothScroller
      {
         return param1 ? horizontalSmoothScroller : verticalSmoothScroller;
      }
      
      private function get horizontalSmoothScroller() : SmoothScroller
      {
         if(_SafeStr_5632 == null)
         {
            _SafeStr_5632 = new SmoothScroller(getHorizontalScrollPosition,setHorizontalSmoothScrollPosition,getHorizontalMaxScroll);
         }
         return _SafeStr_5632;
      }
      
      private function get verticalSmoothScroller() : SmoothScroller
      {
         if(_SafeStr_5532 == null)
         {
            _SafeStr_5532 = new SmoothScroller(getVerticalScrollPosition,setVerticalSmoothScrollPosition,getVerticalMaxScroll);
         }
         return _SafeStr_5532;
      }
      
      private function getHorizontalScrollPosition() : Number
      {
         return scrollH;
      }
      
      private function setHorizontalSmoothScrollPosition(param1:Number) : void
      {
         setScrollH(param1,true);
      }
      
      private function getHorizontalMaxScroll() : Number
      {
         return maxScrollH;
      }
      
      private function getVerticalScrollPosition() : Number
      {
         return scrollV;
      }
      
      private function setVerticalSmoothScrollPosition(param1:Number) : void
      {
         setScrollV(param1,true);
      }
      
      private function getVerticalMaxScroll() : Number
      {
         return maxScrollV;
      }
      
      private function setAbsoluteScrollH(param1:Number) : void
      {
         var _loc2_:Number = maxScrollH;
         if(!isFinite(_loc2_) || _loc2_ <= 0)
         {
            _SafeStr_5315 = 0;
            _container.x = 0;
            return;
         }
         param1 = Math.max(0,Math.min(param1,_loc2_));
         _SafeStr_5315 = param1 / _loc2_;
         _container.x = -param1;
      }
      
      private function setAbsoluteScrollV(param1:Number) : void
      {
         var _loc2_:Number = maxScrollV;
         if(!isFinite(_loc2_) || _loc2_ <= 0)
         {
            _SafeStr_5295 = 0;
            _container.y = 0;
            return;
         }
         param1 = Math.max(0,Math.min(param1,_loc2_));
         _SafeStr_5295 = param1 / _loc2_;
         _container.y = -param1;
      }
      
      private function containerEventHandler(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1884 = null;
         switch(param1.type)
         {
            case "WE_CHILD_REMOVED":
               updateScrollAreaRegion();
               break;
            case "WE_CHILD_RESIZED":
               if(!_SafeStr_7653)
               {
                  updateScrollAreaRegion();
               }
               break;
            case "WE_CHILD_VISIBILITY":
               updateScrollAreaRegion();
               break;
            case "WE_CHILD_RELOCATED":
               updateScrollAreaRegion();
               break;
            case "WE_RESIZED":
               if(_SafeStr_4546)
               {
                  _loc2_ = _SafeCls_1884.allocate("WE_RESIZED",this,null);
                  _SafeStr_4546.dispatchEvent(_loc2_);
                  _loc2_.recycle();
               }
         }
      }
      
      protected function updateScrollAreaRegion() : void
      {
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:_SafeCls_1728 = null;
         var _loc1_:int = 0;
         var _loc3_:* = 0;
         var _loc4_:int = 0;
         var _loc2_:* = 0;
         if(_arrangeListItems && !_SafeStr_4964 && _container)
         {
            _SafeStr_4964 = true;
            _loc6_ = Math.max(0,-_container.x);
            _loc5_ = Math.max(0,-_container.y);
            _loc2_ = uint(_container.numChildren);
            if(_SafeStr_5024)
            {
               _scrollAreaWidth = 0;
               _SafeStr_4693 = _SafeStr_4567;
               _loc4_ = 0;
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  _loc7_ = _container.getChildAt(_loc3_);
                  if(_loc7_.visible)
                  {
                     _loc7_.x = _scrollAreaWidth;
                     _scrollAreaWidth += _loc7_.width + _SafeStr_5124;
                     if(_scaleToFitItems)
                     {
                        _loc1_ = _loc7_.height + _loc7_.y;
                        _SafeStr_4693 = _loc1_ > _SafeStr_4693 ? _loc1_ : _SafeStr_4693;
                     }
                     if(_inverseResizeOnItemUpdate)
                     {
                        _loc1_ = getChildRequiredVerticalSpace(_loc7_);
                        _loc4_ = _loc1_ > _loc4_ ? _loc1_ : _loc4_;
                     }
                  }
                  _loc3_++;
               }
               if(_loc2_ > 0)
               {
                  _scrollAreaWidth -= _SafeStr_5124;
               }
            }
            else
            {
               _scrollAreaWidth = _SafeStr_4563;
               _SafeStr_4693 = 0;
               _loc4_ = 0;
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  _loc7_ = _container.getChildAt(_loc3_);
                  if(_loc7_.visible)
                  {
                     _loc7_.y = _SafeStr_4693;
                     _SafeStr_4693 += _loc7_.height + _SafeStr_5124;
                     if(_scaleToFitItems)
                     {
                        _loc1_ = _loc7_.width + _loc7_.x;
                        _scrollAreaWidth = _loc1_ > _scrollAreaWidth ? _loc1_ : _scrollAreaWidth;
                     }
                     if(_inverseResizeOnItemUpdate)
                     {
                        _loc1_ = getChildRequiredHorizontalSpace(_loc7_);
                        _loc4_ = _loc1_ > _loc4_ ? _loc1_ : _loc4_;
                     }
                  }
                  _loc3_++;
               }
               if(_loc2_ > 0)
               {
                  _SafeStr_4693 -= _SafeStr_5124;
               }
            }
            setAbsoluteScrollH(_loc6_);
            setAbsoluteScrollV(_loc5_);
            _container.height = _SafeStr_4693;
            _container.width = _scrollAreaWidth;
            if(_inverseResizeOnItemUpdate)
            {
               if(_SafeStr_5024)
               {
                  limits.minHeight = _loc4_;
                  limits.maxHeight = _loc4_;
                  _container.height = _loc4_;
               }
               else
               {
                  limits.minWidth = _loc4_;
                  limits.maxWidth = _loc4_;
                  _container.width = _loc4_;
               }
            }
            _SafeStr_4964 = false;
         }
      }
      
      private function getChildRequiredHorizontalSpace(param1:_SafeCls_1728) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:uint = uint(param1.param & 0xC0);
         if(_loc2_ == 128)
         {
            _loc4_ = Math.max(0,param1.x);
            _loc3_ = Math.max(0,_SafeStr_4563 - param1.x - param1.width);
            return param1.limits.minWidth + _loc4_ + _loc3_;
         }
         if(_loc2_ == 64)
         {
            return _SafeStr_4563 - param1.x;
         }
         if(_loc2_ == 192)
         {
            return param1.width;
         }
         return param1.x + param1.width;
      }
      
      private function getChildRequiredVerticalSpace(param1:_SafeCls_1728) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:uint = uint(param1.param & 0x0C00);
         if(_loc4_ == 2048)
         {
            _loc2_ = param1.y;
            _loc3_ = _SafeStr_4567 - param1.y - param1.height;
            return param1.limits.minWidth + _loc2_ + _loc3_;
         }
         if(_loc4_ == 1024)
         {
            return _SafeStr_4567 - param1.y;
         }
         if(_loc4_ == 3072)
         {
            return param1.height;
         }
         return param1.y + param1.height;
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("spacing",_SafeStr_5124));
         _loc1_.push(createProperty("auto_arrange_items",_arrangeListItems));
         _loc1_.push(createProperty("scale_to_fit_items",_scaleToFitItems));
         _loc1_.push(createProperty("resize_on_item_update",_resizeOnItemUpdate));
         _loc1_.push(createProperty("inverse_resize_on_item_update",_inverseResizeOnItemUpdate));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "spacing":
                  spacing = _loc2_.value as int;
                  break;
               case "scale_to_fit_items":
                  scaleToFitItems = _loc2_.value as Boolean;
                  break;
               case "resize_on_item_update":
                  resizeOnItemUpdate = _loc2_.value as Boolean;
                  break;
               case "inverse_resize_on_item_update":
                  inverseResizeOnItemUpdate = _loc2_.value as Boolean;
                  break;
               case "auto_arrange_items":
                  _arrangeListItems = _loc2_.value as Boolean;
            }
         }
         super.properties = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4563 = "_-11l"
 * @identifier _SafeStr_4567 = "_-92k"
 * @identifier _SafeStr_4693 = "_-34"
 * @identifier _SafeStr_4832 = "_-02L"
 * @identifier _SafeStr_4964 = "_-M2u"
 * @identifier _SafeStr_5024 = "_-O2Q"
 * @identifier _SafeStr_5124 = "_-Nl"
 * @identifier _SafeStr_5295 = "_-Pe"
 * @identifier _SafeStr_5315 = "_-Z2Y"
 * @identifier _SafeStr_5532 = "_-O1F"
 * @identifier _SafeStr_5632 = "_-Z1v"
 * @identifier _SafeStr_7653 = "_-V2E"
 * @identifier _SafeStr_8532 = "_-22B"
 */
