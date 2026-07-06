package com.sulake.core.window
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.dynamicstyle.DynamicStyle;
   import com.sulake.core.window.dynamicstyle._SafeCls_2995;
   import com.sulake.core.window.events.WindowDisposeEvent;
   import com.sulake.core.window.events.WindowEventDispatcher;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.graphics.GraphicContext;
   import com.sulake.core.window.graphics.IGraphicContext;
   import com.sulake.core.window.graphics.IGraphicContextHost;
   import com.sulake.core.window.services.IMouseListenerService;
   import com.sulake.core.window.theme._SafeCls_2733;
   import com.sulake.core.window.utils.DefaultAttStruct;
   import com.sulake.core.window.utils.IRectLimiter;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils.WindowRectLimits;
   import com.sulake.core.window.utils._SafeCls_2116;
   import flash.display.BitmapData;
   import flash.display.IBitmapDrawable;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class WindowController extends WindowModel implements _SafeCls_1728, IGraphicContextHost, _SafeCls_2116
   {
      
      private static var _SafeStr_9779:uint = 0;
      
      public static const TAG_EXCLUDE:String = "_EXCLUDE";
      
      public static const TAG_INTERNAL:String = "_INTERNAL";
      
      public static const TAG_COLORIZE:String = "_COLORIZE";
      
      public static const TAG_IGNORE_INHERITED_STYLE:String = "_IGNORE_INHERITED_STYLE";
      
      private static const _SafeStr_5144:Rectangle = new Rectangle();
      
      private static const _POINT_ZERO:Point = new Point();
      
      protected var _SafeStr_4546:WindowEventDispatcher;
      
      protected var _SafeStr_4573:IGraphicContext;
      
      protected var _SafeStr_5594:Function;
      
      protected var _SafeStr_4832:Boolean = true;
      
      protected var _parent:WindowController;
      
      protected var _children:Vector.<_SafeCls_1728>;
      
      protected var _SafeStr_6205:Boolean = false;
      
      protected var _SafeStr_5479:WindowRectLimits;
      
      protected var _immediateClickMode:Boolean = false;
      
      private var _SafeStr_6656:DynamicStyle;
      
      private var _SafeStr_6745:Boolean = false;
      
      private var _SafeStr_5286:Rectangle;
      
      private var _hCenterRem2:int = 0;
      
      private var _SafeStr_9918:Boolean = false;
      
      private var _SafeStr_8872:uint;
      
      private var _SafeStr_7189:_SafeCls_2733;
      
      private var _lookupCache:Dictionary;
      
      public function WindowController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0, param12:String = "")
      {
         var _loc13_:* = 0;
         _SafeStr_8872 = _SafeStr_9779++;
         var _loc14_:XML = param5.getWindowFactory().getLayoutByTypeAndStyle(param2,param3);
         if(param6 == null)
         {
            param6 = new Rectangle(0,0,_loc14_ ? int(_loc14_.attribute("width")) : 10,_loc14_ ? int(_loc14_.attribute("height")) : 10);
         }
         _SafeStr_7189 = param5.getWindowFactory().getThemeManager().getPropertyDefaults(param3);
         super(param11,param1,param2,param3,param4,param5,param6,param10,param12);
         if(!_SafeStr_4573)
         {
            _SafeStr_4573 = getGraphicContext(!testParamFlag(16));
         }
         _SafeStr_5286 = new Rectangle();
         if(_loc14_ != null)
         {
            _SafeStr_5056 = new Rectangle(0,0,int(_loc14_.attribute("width")),int(_loc14_.attribute("height")));
            _SafeStr_4599 = _SafeStr_5056.clone();
            _SafeStr_4555 = _SafeStr_5056.x;
            _SafeStr_4557 = _SafeStr_5056.y;
            _SafeStr_4563 = _SafeStr_5056.width;
            _SafeStr_4567 = _SafeStr_5056.height;
            param5.getWindowParser().parseAndConstruct(_loc14_,this,null);
            _loc13_ = _SafeStr_4575;
            _SafeStr_4575 &= ~12582912;
            setRectangle(param6.x,param6.y,param6.width,param6.height);
            _SafeStr_4575 = _loc13_;
            _SafeStr_4599.x = param6.x;
            _SafeStr_4599.y = param6.y;
            _SafeStr_4599.width = param6.width;
            _SafeStr_4599.height = param6.height;
         }
         var _loc15_:DefaultAttStruct = param5.getWindowFactory().getDefaultsByTypeAndStyle(param2,param3);
         if(_loc15_)
         {
            _SafeStr_5600 = _loc15_.blend;
            _SafeStr_5838 = _loc15_.threshold;
            if(_background != _loc15_.background)
            {
               background = _loc15_.background;
            }
            if(_fillColor != _loc15_.color)
            {
               color = _loc15_.color;
            }
            if(_loc15_.hasRectLimits())
            {
               WindowRectLimits(limits).assign(_loc15_.width_min,_loc15_.width_max,_loc15_.height_min,_loc15_.height_max);
            }
         }
         if(param9)
         {
            this.properties = param9;
         }
         _SafeStr_5594 = param8;
         if(param7 != null)
         {
            _parent = param7 as WindowController;
            WindowController(param7).addChild(this);
            if(_SafeStr_4573)
            {
               _context.invalidate(this,null,1);
            }
         }
      }
      
      private static function calculateMouseRegion(param1:WindowController, param2:Rectangle) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Rectangle = new Rectangle();
         param1.getGlobalRectangle(_loc3_);
         var _loc5_:int = param1.numChildren;
         var _loc4_:int = _loc3_.x;
         var _loc6_:int = _loc3_.y;
         param2.left = _loc4_ < param2.left ? _loc4_ : param2.left;
         param2.top = _loc6_ < param2.top ? _loc6_ : param2.top;
         param2.right = _loc3_.right > param2.right ? _loc3_.right : param2.right;
         param2.bottom = _loc3_.bottom > param2.bottom ? _loc3_.bottom : param2.bottom;
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            WindowController.calculateMouseRegion(param1.getChildAt(_loc7_) as WindowController,param2);
            _loc7_++;
         }
      }
      
      public static function expandToAccommodateChild(param1:WindowController, param2:_SafeCls_1728) : void
      {
         var _loc6_:* = 0;
         var _loc9_:* = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = param1.width;
         var _loc5_:int = param1.height;
         var _loc8_:Boolean = false;
         if(param2.x < 0)
         {
            _loc4_ = param2.x;
            _loc10_ -= _loc4_;
            param2.x = 0;
            _loc8_ = true;
         }
         if(param2.right > _loc10_)
         {
            _loc10_ = param2.x + param2.width;
            _loc8_ = true;
         }
         if(param2.y < 0)
         {
            _loc3_ = param2.y;
            _loc5_ -= _loc3_;
            param2.y = 0;
            _loc8_ = true;
         }
         if(param2.bottom > _loc5_)
         {
            _loc5_ = param2.y + param2.height;
            _loc8_ = true;
         }
         if(_loc8_)
         {
            _loc6_ = uint(param1.param & (0x020000 | 0x024000));
            if(_loc6_)
            {
               param1.setParamFlag(_loc6_,false);
            }
            param1.setRectangle(param1.x + _loc4_,param1.y + _loc3_,_loc10_,_loc5_);
            if(_loc3_ != 0 || _loc4_ != 0)
            {
               var _loc7_:uint = uint(param1.numChildren);
               _loc9_ = 0;
               while(_loc9_ < _loc7_)
               {
                  _SafeCls_1728(param1.getChildAt(_loc9_)).offset(-_loc4_,-_loc3_);
                  _loc9_++;
               }
            }
            if(_loc6_)
            {
               param1.setParamFlag(_loc6_,true);
            }
         }
      }
      
      public static function resizeToAccommodateChildren(param1:WindowController) : void
      {
         var _loc11_:_SafeCls_1728 = null;
         var _loc9_:* = 0;
         var _loc7_:* = 0;
         var _loc5_:int = -2147483648;
         var _loc10_:int = -2147483648;
         var _loc8_:Boolean = false;
         var _loc6_:uint = uint(param1.numChildren);
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc11_ = param1.getChildAt(_loc9_);
            if(_loc11_.visible && _loc11_.x + _loc11_.width > _loc5_)
            {
               _loc5_ = _loc11_.x + _loc11_.width;
               _loc8_ = true;
            }
            if(_loc11_.visible && _loc11_.y + _loc11_.height > _loc10_)
            {
               _loc10_ = _loc11_.y + _loc11_.height;
               _loc8_ = true;
            }
            _loc9_++;
         }
         if(_loc8_)
         {
            _loc7_ = uint(param1.param & (0x020000 | 0x024000));
            if(_loc7_)
            {
               param1.setParamFlag(_loc7_,false);
            }
            param1.width = _loc5_;
            param1.height = _loc10_;
            if(_loc7_)
            {
               param1.setParamFlag(_loc7_,true);
            }
         }
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function get procedure() : Function
      {
         return _SafeStr_5594 ?? (_parent != null ? _parent.procedure : nullEventProc);
      }
      
      public function get filters() : Array
      {
         return hasGraphicsContext() ? getGraphicContext(true).filters : [];
      }
      
      public function get parent() : _SafeCls_1728
      {
         return _parent;
      }
      
      public function get debug() : Boolean
      {
         return _SafeStr_6205;
      }
      
      public function get limits() : IRectLimiter
      {
         return _SafeStr_5479 ? _SafeStr_5479 : (_SafeStr_5479 = new WindowRectLimits(this));
      }
      
      public function get immediateClickMode() : Boolean
      {
         return _immediateClickMode;
      }
      
      public function set x(param1:int) : void
      {
         if(param1 != _SafeStr_4555)
         {
            setRectangle(param1,_SafeStr_4557,_SafeStr_4563,_SafeStr_4567);
         }
      }
      
      public function set y(param1:int) : void
      {
         if(param1 != _SafeStr_4557)
         {
            setRectangle(_SafeStr_4555,param1,_SafeStr_4563,_SafeStr_4567);
         }
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set width(param1:int) : void
      {
         if(param1 != _SafeStr_4563)
         {
            setRectangle(_SafeStr_4555,_SafeStr_4557,param1,_SafeStr_4567);
         }
      }
      
      public function set height(param1:int) : void
      {
         if(param1 != _SafeStr_4567)
         {
            setRectangle(_SafeStr_4555,_SafeStr_4557,_SafeStr_4563,param1);
         }
      }
      
      public function set position(param1:Point) : void
      {
         setRectangle(param1.x,param1.y,_SafeStr_4563,_SafeStr_4567);
      }
      
      public function set rectangle(param1:Rectangle) : void
      {
         setRectangle(param1.x,param1.y,param1.width,param1.height);
      }
      
      public function set background(param1:Boolean) : void
      {
         _background = param1;
         _fillColor = _background ? _fillColor | _alphaColor : _fillColor & 0xFFFFFF;
         _SafeStr_4832 ||= param1;
         _context.invalidate(this,null,1);
      }
      
      public function set color(param1:uint) : void
      {
         _alphaColor = param1 & 0xFF000000;
         _fillColor = _background ? param1 : param1 & 0xFFFFFF;
         _context.invalidate(this,null,1);
      }
      
      public function set alpha(param1:uint) : void
      {
         _alphaColor = param1 << 24;
         _fillColor = _background ? _alphaColor | _fillColor : 0xFFFFFF & _fillColor;
         _context.invalidate(this,null,1);
      }
      
      public function set blend(param1:Number) : void
      {
         param1 = param1 > 1 ? 1 : (param1 < 0 ? 0 : param1);
         if(param1 != _SafeStr_5600)
         {
            _SafeStr_5600 = param1;
            _context.invalidate(this,null,16);
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1884 = null;
         if(param1 != _SafeStr_5208)
         {
            _SafeStr_5208 = param1;
            if(_SafeStr_4573 && !param1)
            {
               _SafeStr_4573.visible = false;
            }
            _context.invalidate(this,null,1);
            _loc2_ = _SafeCls_1884.allocate("WE_CHILD_VISIBILITY",this,this);
            update(this,_loc2_);
            _loc2_.recycle();
         }
      }
      
      public function set type(param1:uint) : void
      {
         if(param1 != _SafeStr_4778)
         {
            _SafeStr_4778 = param1;
            _context.invalidate(this,null,1);
         }
      }
      
      public function set caption(param1:String) : void
      {
         param1 = param1 ? param1 : "";
         if(param1 != caption)
         {
            _caption = param1;
            _context.invalidate(this,null,1);
         }
      }
      
      public function set tags(param1:Array) : void
      {
         if(param1 != null)
         {
            _SafeStr_5149 = param1;
         }
      }
      
      public function set mouseThreshold(param1:uint) : void
      {
         _SafeStr_5838 = param1 > 255 ? 255 : param1;
      }
      
      public function set ignoreMouseEvents(param1:Boolean) : void
      {
         _ignoreMouseEvents = param1;
      }
      
      public function set procedure(param1:Function) : void
      {
         _SafeStr_5594 = param1;
      }
      
      public function set filters(param1:Array) : void
      {
         if(hasGraphicsContext())
         {
            getGraphicContext(true).filters = param1;
         }
      }
      
      public function set debug(param1:Boolean) : void
      {
         _SafeStr_6205 = param1;
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function set offsetX(param1:int) : void
      {
         _offsetX = param1;
      }
      
      public function set offsetY(param1:int) : void
      {
         _offsetY = param1;
      }
      
      public function set etching(param1:Array) : void
      {
      }
      
      public function set state(param1:uint) : void
      {
         if(param1 != _SafeStr_4597)
         {
            _SafeStr_4597 = param1;
            _context.invalidate(this,null,8);
         }
      }
      
      public function set dynamicStyleColor(param1:ColorTransform) : void
      {
         _SafeStr_8593 = param1;
      }
      
      public function get dynamicStyleColor() : ColorTransform
      {
         return _SafeStr_8593;
      }
      
      public function set style(param1:uint) : void
      {
         var _loc2_:Array = null;
         var _loc3_:WindowController = null;
         var _loc4_:* = 0;
         if(param1 != _style)
         {
            _style = param1;
            _loc2_ = [];
            groupChildrenWithTag("_INTERNAL",_loc2_);
            _loc4_ = _loc2_.length;
            while(--_loc4_ > -1)
            {
               _loc3_ = _loc2_[_loc4_] as WindowController;
               if(_loc3_.tags.indexOf("_IGNORE_INHERITED_STYLE") == -1)
               {
                  _loc3_.style = _style;
               }
            }
            _context.invalidate(this,null,1);
            _SafeStr_7189 = _context.getWindowFactory().getThemeManager().getPropertyDefaults(_style);
         }
      }
      
      public function set dynamicStyle(param1:String) : void
      {
         _SafeStr_6133 = param1;
         _context.invalidate(this,null,1);
      }
      
      public function set clipping(param1:Boolean) : void
      {
         if(param1 != _SafeStr_6585)
         {
            _SafeStr_6585 = param1;
            _context.invalidate(this,null,1);
         }
      }
      
      public function get host() : _SafeCls_1728
      {
         return _parent == desktop ? this : _parent.host;
      }
      
      public function get desktop() : _SafeCls_1829
      {
         return _context.getDesktopWindow();
      }
      
      public function set parent(param1:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1884 = null;
         if(param1 == this)
         {
            throw new Error("Attempted to assign self as parent!");
         }
         if(param1 != null && param1.context != _context)
         {
            _context = WindowContext(param1.context);
            if(_children)
            {
               for each(var _loc4_ in _children)
               {
                  _loc4_.parent = this;
               }
            }
         }
         var _loc2_:_SafeCls_1728 = _parent;
         if(_parent != param1)
         {
            if(_parent != null)
            {
               _parent.removeChild(this);
            }
            _parent = WindowController(param1);
            if(_parent != null)
            {
               _SafeStr_5286 = _parent.rectangle;
               _SafeStr_4599.x = _SafeStr_4555;
               _SafeStr_4599.y = _SafeStr_4557;
               _SafeStr_4599.width = _SafeStr_4563;
               _SafeStr_4599.height = _SafeStr_4567;
               _loc3_ = _SafeCls_1884.allocate("WE_PARENT_ADDED",this,_parent);
               update(this,_loc3_);
            }
            else
            {
               _SafeStr_5286.x = 0;
               _SafeStr_5286.y = 0;
               _SafeStr_5286.width = 0;
               _SafeStr_5286.height = 0;
               _loc3_ = _SafeCls_1884.allocate("WE_PARENT_REMOVED",this,_loc2_);
               update(this,_loc3_);
            }
            _loc3_.recycle();
         }
      }
      
      public function hasGraphicsContext() : Boolean
      {
         return _SafeStr_4573 != null || !testParamFlag(16);
      }
      
      public function getGraphicContext(param1:Boolean) : IGraphicContext
      {
         if(param1 && !_SafeStr_4573)
         {
            _SafeStr_4573 = new GraphicContext("GC {" + _name + "}",1,new Rectangle(_SafeStr_4555,_SafeStr_4557,_SafeStr_4563,_SafeStr_4567));
            _SafeStr_4573.visible = _SafeStr_5208;
         }
         return _SafeStr_4573;
      }
      
      public function setupGraphicsContext() : IGraphicContext
      {
         var _loc1_:int = 0;
         _SafeStr_4573 = getGraphicContext(true);
         if(_parent)
         {
            _parent.setupGraphicsContext();
         }
         if(_children && _children.length > 0)
         {
            if(_SafeStr_4573.numChildContexts != numChildren)
            {
               _loc1_ = 0;
               for each(var _loc2_ in _children)
               {
                  _SafeStr_4573.addChildContextAt(_loc2_.getGraphicContext(true),_loc1_++);
               }
            }
         }
         _SafeStr_6745 = true;
         return _SafeStr_4573;
      }
      
      public function releaseGraphicsContext() : void
      {
         _SafeStr_6745 = false;
         if(!_SafeStr_4573)
         {
         }
      }
      
      public function clone() : _SafeCls_1728
      {
         var _loc2_:Class = Object(this).constructor;
         var _loc1_:WindowController = new _loc2_(_name,_SafeStr_4778,_style,_SafeStr_4575,_context,new Rectangle(_SafeStr_4555,_SafeStr_4557,_SafeStr_4563,_SafeStr_4567),null,_SafeStr_5594,properties,_SafeStr_5149 ? _SafeStr_5149.concat() : null,_SafeStr_4872) as WindowController;
         _loc1_.dynamicStyle = _SafeStr_6133;
         _loc1_._SafeStr_5838 = _SafeStr_5838;
         _loc1_._ignoreMouseEvents = _ignoreMouseEvents;
         _loc1_._SafeStr_4832 = _SafeStr_4832;
         _loc1_._SafeStr_6205 = _SafeStr_6205;
         _loc1_._SafeStr_5286 = _SafeStr_5286.clone();
         _loc1_._hCenterRem2 = _hCenterRem2;
         _loc1_._SafeStr_4555 = _SafeStr_4555;
         _loc1_._SafeStr_4557 = _SafeStr_4557;
         _loc1_._SafeStr_4563 = _SafeStr_4563;
         _loc1_._SafeStr_4567 = _SafeStr_4567;
         _loc1_._SafeStr_5056 = _SafeStr_5056.clone();
         _loc1_._SafeStr_4599 = _SafeStr_4599.clone();
         _loc1_._SafeStr_4861 = _SafeStr_4861 ? _SafeStr_4861.clone() : null;
         _loc1_._SafeStr_4879 = _SafeStr_4879 ? _SafeStr_4879.clone() : null;
         _loc1_._SafeStr_5479 = _SafeStr_5479 ? _SafeStr_5479.clone(_loc1_) : null;
         _loc1_._context = _context;
         _loc1_._fillColor = _fillColor;
         _loc1_._alphaColor = _alphaColor;
         _loc1_.clipping = _SafeStr_6585;
         _loc1_._SafeStr_5208 = _SafeStr_5208;
         _loc1_._SafeStr_5600 = _SafeStr_5600;
         if(_loc1_._SafeStr_4573 && !_loc1_.testParamFlag(16))
         {
            _loc1_._SafeStr_4573.blend = _SafeStr_5600;
         }
         _loc1_._SafeStr_4575 = _SafeStr_4575;
         _loc1_._SafeStr_4597 = _SafeStr_4597;
         _loc1_._name = _name;
         _loc1_._SafeStr_4872 = _SafeStr_4872;
         _loc1_.caption = _caption;
         _loc1_.background = _background;
         cloneChildWindows(_loc1_);
         return _loc1_;
      }
      
      protected function cloneChildWindows(param1:WindowController) : void
      {
         var _loc2_:* = null;
         if(_children)
         {
            for each(_loc2_ in _children)
            {
               if(_loc2_.tags.indexOf("_EXCLUDE") == -1)
               {
                  param1.addChild(_loc2_.clone());
               }
            }
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:WindowDisposeEvent = null;
         if(!_disposed)
         {
            _lookupCache = null;
            immediateClickMode = false;
            _SafeStr_5594 = null;
            if(!_context.disposed)
            {
               if(!isChildWindow())
               {
                  if(getStateFlag(1))
                  {
                     deactivate();
                  }
               }
            }
            if(_children)
            {
               while(_children.length > 0)
               {
                  _SafeCls_47(_children.pop()).dispose();
               }
            }
            _children = null;
            if(parent)
            {
               parent = null;
            }
            if(_SafeStr_4546)
            {
               _loc1_ = WindowDisposeEvent.allocate(this);
               _SafeStr_4546.dispatchEvent(_loc1_);
               _loc1_.recycle();
               if(_SafeStr_4546 is _SafeCls_47)
               {
                  _SafeCls_47(_SafeStr_4546).dispose();
                  _SafeStr_4546 = null;
               }
            }
            if(_SafeStr_4573 != null)
            {
               _SafeStr_4573.dispose();
               _SafeStr_4573 = null;
            }
            super.dispose();
         }
      }
      
      public function toString() : String
      {
         return "[Window " + getQualifiedClassName(this) + " " + _name + " " + _SafeStr_8872 + "]";
      }
      
      override public function invalidate(param1:Rectangle = null) : void
      {
         _context.invalidate(this,param1,1);
      }
      
      public function resolve() : uint
      {
         return 0;
      }
      
      public function center() : void
      {
         if(_parent != null)
         {
            x = _parent.width / 2 - _SafeStr_4563 / 2;
            y = _parent.height / 2 - _SafeStr_4567 / 2;
         }
      }
      
      public function setRectangle(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc13_:* = 0;
         var _loc14_:int = 0;
         var _loc7_:int = 0;
         var _loc15_:_SafeCls_1884 = null;
         if(_SafeStr_5479)
         {
            param4 = Math.max(_SafeStr_5479.minHeight,param4);
            param4 = Math.min(_SafeStr_5479.maxHeight,param4);
            param3 = Math.max(_SafeStr_5479.minWidth,param3);
            param3 = Math.min(_SafeStr_5479.maxWidth,param3);
         }
         var _loc8_:Boolean = param1 != _SafeStr_4555;
         var _loc11_:Boolean = param3 != _SafeStr_4563;
         var _loc5_:Boolean = param1 != _SafeStr_4555 || param2 != _SafeStr_4557;
         var _loc12_:Boolean = _loc11_ || param4 != _SafeStr_4567;
         var _loc10_:int = _hCenterRem2;
         var _loc9_:Boolean = false;
         var _loc6_:int = param1;
         if(_loc12_ && !_loc5_)
         {
            _loc13_ = uint(_SafeStr_4575 & 0x0C0000);
            if(_loc11_)
            {
               if(_loc13_ == 786432)
               {
                  _loc14_ = _loc10_ - (param3 - _SafeStr_4563);
                  _loc7_ = _loc14_ / 2;
                  param1 += _loc7_;
                  _loc10_ = _loc14_ - _loc7_ * 2;
                  _loc9_ = true;
                  _loc6_ = param1;
                  _loc5_ = param1 != _SafeStr_4555 || param2 != _SafeStr_4557;
               }
               else if(_loc13_ == 262144)
               {
                  param1 -= param3 - _SafeStr_4563;
                  _loc5_ = true;
               }
            }
            _loc13_ = uint(_SafeStr_4575 & 0x300000);
            if(_loc13_ == 3145728)
            {
               param2 -= (param4 - _SafeStr_4567) / 2;
               _loc5_ = true;
            }
            else if(_loc13_ == 1048576)
            {
               param2 -= param4 - _SafeStr_4567;
               _loc5_ = true;
            }
         }
         if(testParamFlag(32))
         {
            if(_parent != null && _parent.name != "_CONTEXT_SUBSTITUTE_PARENT")
            {
               param1 = int(param1 < 0 ? 0 : param1);
               param2 = int(param2 < 0 ? 0 : param2);
               if(_loc5_)
               {
                  param1 -= param1 + param3 > _parent.width ? param1 + param3 - _parent.width : 0;
                  param2 -= param2 + param4 > _parent.height ? param2 + param4 - _parent.height : 0;
                  _loc5_ = param1 != _SafeStr_4555 || param2 != _SafeStr_4557;
               }
               else
               {
                  param3 -= param1 + param3 > _parent.width ? param1 + param3 - _parent.width : 0;
                  param4 -= param2 + param4 > _parent.height ? param2 + param4 - _parent.height : 0;
                  _loc12_ = param3 != _SafeStr_4563 || param4 != _SafeStr_4567;
               }
            }
         }
         if(_loc5_ || _loc12_)
         {
            if(_loc5_)
            {
               _loc15_ = _SafeCls_1884.allocate("WE_RELOCATE",this,null,true);
               update(this,_loc15_);
               if(_loc15_.isWindowOperationPrevented())
               {
                  _loc5_ = false;
               }
               _loc15_.recycle();
            }
            if(_loc12_)
            {
               _loc15_ = _SafeCls_1884.allocate("WE_RESIZE",this,null,true);
               update(this,_loc15_);
               if(_loc15_.isWindowOperationPrevented())
               {
                  _loc12_ = false;
               }
               _loc15_.recycle();
            }
            if(_loc8_ && (_loc5_ || _loc12_))
            {
               _hCenterRem2 = 0;
            }
            else if(_loc11_ && _loc12_)
            {
               _hCenterRem2 = _loc9_ && (!_loc5_ || param1 == _loc6_) ? _loc10_ : 0;
            }
            if(_loc5_)
            {
               _SafeStr_4599.x = _SafeStr_4555;
               _SafeStr_4599.y = _SafeStr_4557;
               _SafeStr_4599.width = _SafeStr_4563;
               _SafeStr_4599.height = _SafeStr_4567;
               _SafeStr_4555 = param1;
               _SafeStr_4557 = param2;
            }
            if(_loc12_)
            {
               _SafeStr_4599.width = _SafeStr_4563;
               _SafeStr_4599.height = _SafeStr_4567;
               _SafeStr_4563 = param3;
               _SafeStr_4567 = param4;
            }
            if(_loc5_)
            {
               _loc15_ = _SafeCls_1884.allocate("WE_RELOCATED",this,null);
               update(this,_loc15_);
               _loc15_.recycle();
            }
            if(_loc12_)
            {
               _loc15_ = _SafeCls_1884.allocate("WE_RESIZED",this,null);
               update(this,_loc15_);
               _loc15_.recycle();
            }
         }
      }
      
      public function getRegionProperties(param1:Rectangle = null, param2:Rectangle = null, param3:Rectangle = null, param4:Rectangle = null) : void
      {
         if(param1 != null)
         {
            param1.x = _SafeStr_4555;
            param1.y = _SafeStr_4557;
            param1.width = _SafeStr_4563;
            param1.height = _SafeStr_4567;
         }
         if(param2 != null)
         {
            param2.x = _SafeStr_4599.x;
            param2.y = _SafeStr_4599.y;
            param2.width = _SafeStr_4599.width;
            param2.height = _SafeStr_4599.height;
         }
         if(param3 != null && _SafeStr_4861 != null)
         {
            param3.x = _SafeStr_4861.x;
            param3.y = _SafeStr_4861.y;
            param3.width = _SafeStr_4861.width;
            param3.height = _SafeStr_4861.height;
         }
         if(param4 != null && _SafeStr_4879 != null)
         {
            param4.x = _SafeStr_4879.x;
            param4.y = _SafeStr_4879.y;
            param4.width = _SafeStr_4879.width;
            param4.height = _SafeStr_4879.height;
         }
      }
      
      public function setRegionProperties(param1:Rectangle = null, param2:Rectangle = null, param3:Rectangle = null) : void
      {
         if(param3 != null)
         {
            if(param3.width < 0 || param3.height < 0)
            {
               throw new Error("Invalid rectangle; maximized size can\'t be less than zero!");
            }
            if(_SafeStr_4879 == null)
            {
               _SafeStr_4879 = new Rectangle();
            }
            _SafeStr_4879.x = param3.x;
            _SafeStr_4879.y = param3.y;
            _SafeStr_4879.width = param3.width;
            _SafeStr_4879.height = param3.height;
         }
         if(param2 != null)
         {
            if(param2.width < 0 || param2.height < 0)
            {
               throw new Error("Invalid rectangle; minimized size can\'t be less than zero!");
            }
            if(_SafeStr_4861 == null)
            {
               _SafeStr_4861 = new Rectangle();
            }
            _SafeStr_4861.x = param2.x;
            _SafeStr_4861.y = param2.y;
            _SafeStr_4861.width = param2.width;
            _SafeStr_4861.height = param2.height;
         }
         if(param3.width < param2.width || param3.height < param2.height)
         {
            param3.width = param2.width;
            param3.height = param2.height;
            throw new Error("Maximized rectangle can\'t be smaller than minimized rectangle!");
         }
         if(param1 != null)
         {
            setRectangle(param1.x,param1.y,param1.width,param1.height);
         }
      }
      
      public function buildFromXML(param1:XML, param2:_SafeCls_481 = null) : Boolean
      {
         return _context.getWindowParser().parseAndConstruct(param1,this,param2) != null;
      }
      
      public function fetchDrawBuffer() : IBitmapDrawable
      {
         return !testParamFlag(16) ? getGraphicContext(true).fetchDrawBuffer() : (_parent != null ? _parent.fetchDrawBuffer() : null);
      }
      
      public function getDrawRegion(param1:Rectangle) : void
      {
         if(!testParamFlag(16))
         {
            param1.x = 0;
            param1.y = 0;
            param1.width = _SafeStr_4563;
            param1.height = _SafeStr_4567;
         }
         else if(_parent != null)
         {
            _parent.getDrawRegion(param1);
            param1.x += _SafeStr_4555;
            param1.y += _SafeStr_4557;
            param1.width = _SafeStr_4563;
            param1.height = _SafeStr_4567;
         }
         else
         {
            param1.x = 0;
            param1.y = 0;
            param1.width = 0;
            param1.height = 0;
         }
      }
      
      public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         var _loc5_:IMouseListenerService = null;
         var _loc6_:_SafeCls_1728 = null;
         var _loc4_:_SafeCls_1884 = null;
         var _loc3_:* = 0;
         if(!testParamFlag(9))
         {
            procedure(param2,this);
            if(_disposed)
            {
               return true;
            }
            if(!param2.isWindowOperationPrevented())
            {
               if(hasEventListener(param2.type))
               {
                  _SafeStr_4546.dispatchEvent(param2);
                  if(_disposed)
                  {
                     return true;
                  }
               }
            }
            if(param2.cancelable)
            {
               if(param2.isWindowOperationPrevented())
               {
                  return true;
               }
            }
         }
         if(param2 is WindowMouseEvent)
         {
            loop2:
            switch(param2.type)
            {
               case "WME_DOWN":
                  if(activate())
                  {
                     if(param2.cancelable)
                     {
                        param2.preventDefault();
                     }
                  }
                  if(disposed)
                  {
                     return true;
                  }
                  setStateFlag(16,true);
                  _loc5_ = _context.getWindowServices().getMouseListenerService();
                  _loc5_.begin(this);
                  _loc5_.eventTypes.push("WME_UP");
                  _loc5_.areaLimit = 3;
                  if(testParamFlag(257))
                  {
                     _loc6_ = this;
                     while(_loc6_ != null)
                     {
                        if(_loc6_.testParamFlag(32768))
                        {
                           _context.getWindowServices().getMouseDraggingService().begin(_loc6_);
                           break;
                        }
                        _loc6_ = _loc6_.parent;
                     }
                  }
                  if((_SafeStr_4575 & 0x3000) > 0)
                  {
                     _loc6_ = this;
                     while(true)
                     {
                        if(_loc6_ == null)
                        {
                           break loop2;
                        }
                        if(_loc6_.testParamFlag(65536))
                        {
                           break;
                        }
                        _loc6_ = _loc6_.parent;
                     }
                     _context.getWindowServices().getMouseScalingService().begin(_loc6_,_SafeStr_4575 & 0x3000);
                  }
                  break;
               case "WME_UP":
                  if(testStateFlag(16))
                  {
                     setStateFlag(16,false);
                  }
                  _context.getWindowServices().getMouseListenerService().end(this);
                  if(testParamFlag(32768))
                  {
                     _context.getWindowServices().getMouseDraggingService().end(this);
                  }
                  if(testParamFlag(65536))
                  {
                     _context.getWindowServices().getMouseScalingService().end(this);
                  }
                  break;
               case "WME_OUT":
                  if(testStateFlag(4))
                  {
                     setStateFlag(4,false);
                  }
                  if(testStateFlag(16))
                  {
                     setStateFlag(16,false);
                  }
                  break;
               case "WME_OVER":
                  if(!testStateFlag(4))
                  {
                     setStateFlag(4,true);
                  }
                  break;
               case "WME_WHEEL":
               case "WME_WHEEL_HORIZONTAL":
                  return false;
            }
         }
         else if(param2 is _SafeCls_1884)
         {
            switch(param2.type)
            {
               case "WE_RESIZED":
                  if(param1 == this)
                  {
                     _SafeStr_5144.x = _SafeStr_4555 < _SafeStr_4599.x ? _SafeStr_4555 : _SafeStr_4599.x;
                     _SafeStr_5144.y = _SafeStr_4557 < _SafeStr_4599.y ? _SafeStr_4557 : _SafeStr_4599.y;
                     _SafeStr_5144.right = _SafeStr_4555 + _SafeStr_4563 > _SafeStr_4599.right ? _SafeStr_4555 + _SafeStr_4563 : _SafeStr_4599.right;
                     _SafeStr_5144.bottom = _SafeStr_4557 + _SafeStr_4567 > _SafeStr_4599.bottom ? _SafeStr_4557 + _SafeStr_4567 : _SafeStr_4599.bottom;
                     _SafeStr_5144.offset(-_SafeStr_4555,-_SafeStr_4557);
                     _context.invalidate(this,_SafeStr_5144,2);
                     _loc4_ = _SafeCls_1884.allocate("WE_PARENT_RESIZED",this,null);
                     notifyChildren(_loc4_);
                     _loc4_.recycle();
                     if(testParamFlag(192,192))
                     {
                        updateScaleRelativeToParent();
                     }
                     else if(testParamFlag(3072,3072))
                     {
                        updateScaleRelativeToParent();
                     }
                     if(_parent != null)
                     {
                        _loc3_ = _SafeStr_4575;
                        _SafeStr_4575 &= -3265;
                        if(testParamFlag(4194304))
                        {
                           _parent.width += _SafeStr_4563 - _SafeStr_4599.width;
                        }
                        if(testParamFlag(8388608))
                        {
                           _parent.height += _SafeStr_4567 - _SafeStr_4599.height;
                        }
                        _SafeStr_4575 = _loc3_;
                        _loc4_ = _SafeCls_1884.allocate("WE_CHILD_RESIZED",_parent,this);
                        _parent.update(this,_loc4_);
                        _loc4_.recycle();
                     }
                  }
                  break;
               case "WE_RELOCATED":
                  if(param1 == this)
                  {
                     _SafeStr_5144.x = _SafeStr_4555 < _SafeStr_4599.x ? _SafeStr_4555 : _SafeStr_4599.x;
                     _SafeStr_5144.y = _SafeStr_4557 < _SafeStr_4599.y ? _SafeStr_4557 : _SafeStr_4599.y;
                     _SafeStr_5144.right = _SafeStr_4555 + _SafeStr_4563 > _SafeStr_4599.right ? _SafeStr_4555 + _SafeStr_4563 : _SafeStr_4599.right;
                     _SafeStr_5144.bottom = _SafeStr_4557 + _SafeStr_4567 > _SafeStr_4599.bottom ? _SafeStr_4557 + _SafeStr_4567 : _SafeStr_4599.bottom;
                     _SafeStr_5144.offset(-_SafeStr_4555,-_SafeStr_4557);
                     _context.invalidate(this,_SafeStr_5144,4);
                     _loc4_ = _SafeCls_1884.allocate("WE_PARENT_RELOCATED",this,null);
                     notifyChildren(_loc4_);
                     _loc4_.recycle();
                     if(_parent != null)
                     {
                        _loc4_ = _SafeCls_1884.allocate("WE_CHILD_RELOCATED",_parent,this);
                        _parent.update(this,_loc4_);
                        _loc4_.recycle();
                     }
                  }
                  break;
               case "WE_ACTIVATED":
                  if(param1 == this)
                  {
                     _loc4_ = _SafeCls_1884.allocate("WE_PARENT_ACTIVATED",this,null);
                     notifyChildren(_loc4_);
                     _loc4_.recycle();
                     if(_parent != null)
                     {
                        _loc4_ = _SafeCls_1884.allocate("WE_CHILD_ACTIVATED",_parent,this);
                        _parent.update(this,_loc4_);
                        _loc4_.recycle();
                     }
                  }
                  break;
               case "WE_PARENT_ADDED":
                  if(testParamFlag(192,192))
                  {
                     updateScaleRelativeToParent();
                  }
                  else if(testParamFlag(3072,3072))
                  {
                     updateScaleRelativeToParent();
                  }
                  _context.invalidate(this,null,1);
                  if(_SafeStr_9918)
                  {
                     invalidateOwnGraphicContextDescendants();
                  }
                  _SafeStr_9918 = true;
                  break;
               case "WE_PARENT_RESIZED":
                  _parent.getRegionProperties(null,_SafeStr_5286);
                  updateScaleRelativeToParent();
                  break;
               case "WE_CHILD_ADDED":
                  if(testParamFlag(147456))
                  {
                     scaleToAccommodateChildren();
                  }
                  else if(testParamFlag(131072))
                  {
                     expandToAccommodateChild(this,param2.related);
                  }
                  renderDynamicStyle();
                  break;
               case "WE_CHILD_REMOVED":
                  if(testParamFlag(147456))
                  {
                     scaleToAccommodateChildren();
                  }
                  break;
               case "WE_CHILD_ACTIVATED":
                  activate();
                  break;
               case "WE_CHILD_RESIZED":
                  if(testParamFlag(147456))
                  {
                     scaleToAccommodateChildren();
                     break;
                  }
                  if(testParamFlag(131072))
                  {
                     expandToAccommodateChild(this,param2.related);
                  }
                  break;
               case "WE_CHILD_RELOCATED":
                  if(testParamFlag(147456))
                  {
                     scaleToAccommodateChildren();
                     break;
                  }
                  if(testParamFlag(131072))
                  {
                     expandToAccommodateChild(this,param2.related);
                  }
                  break;
               case "WE_CHILD_VISIBILITY":
                  if(param1 == this)
                  {
                     if(_parent != null)
                     {
                        _loc4_ = _SafeCls_1884.allocate("WE_CHILD_VISIBILITY",_parent,this);
                        _parent.update(this,_loc4_);
                        _loc4_.recycle();
                     }
                  }
            }
         }
         return true;
      }
      
      private function renderDynamicStyle() : void
      {
         var _loc1_:* = 0;
         if(_SafeStr_6133 == "")
         {
            return;
         }
         if(!_SafeStr_6656 || _SafeStr_6656.name != _SafeStr_6133)
         {
            _SafeStr_6656 = _SafeCls_2995.getStyle(_SafeStr_6133);
         }
         if(getStateFlag(32))
         {
            _loc1_ = 32;
         }
         else if(getStateFlag(16))
         {
            _loc1_ = 16;
         }
         else if(getStateFlag(4))
         {
            _loc1_ = 4;
         }
         else
         {
            _loc1_ = 0;
         }
         applyDynamicStyleByState(this,_SafeStr_6656,_loc1_);
         if(_children)
         {
            recursivelyUpdateChildrensDynamicStyles(_children,_loc1_);
         }
      }
      
      private function applyDynamicStyleByState(param1:WindowController, param2:DynamicStyle, param3:uint) : void
      {
         var _loc5_:Array = null;
         var _loc4_:Object = param2.getStyleByWindowState(param3);
         param1.offsetX = _loc4_.offsetX ? _loc4_.offsetX : 0;
         param1.offsetY = _loc4_.offsetY ? _loc4_.offsetY : 0;
         if(param1.hasGraphicsContext())
         {
            param1._SafeStr_4573.getDisplayObject().transform.colorTransform = param2.getColorTransform(param3);
         }
         else
         {
            param1._SafeStr_8593 = param2.getColorTransform(param3);
            param1.invalidate();
         }
         if(_loc4_.etchingPoint)
         {
            _loc5_ = [_loc4_.etchingColor,_loc4_.etchingPoint[0],_loc4_.etchingPoint[1]];
            param1.etching = _loc5_;
            param1.invalidate();
         }
         else
         {
            param1.etching = [0,0,1];
            param1.invalidate();
         }
      }
      
      private function recursivelyUpdateChildrensDynamicStyles(param1:Vector.<_SafeCls_1728>, param2:uint) : void
      {
         for each(var _loc3_ in param1)
         {
            if(_SafeStr_6656.getChildStyle(_loc3_))
            {
               applyDynamicStyleByState(_loc3_,_SafeStr_6656.getChildStyle(_loc3_),param2);
            }
            if(_loc3_._children)
            {
               recursivelyUpdateChildrensDynamicStyles(_loc3_._children,param2);
            }
         }
      }
      
      private function invalidateOwnGraphicContextDescendants() : void
      {
         if(_children == null)
         {
            return;
         }
         for each(var _loc1_ in _children)
         {
            if(!_loc1_.testParamFlag(16))
            {
               _loc1_.invalidate();
            }
            _loc1_.invalidateOwnGraphicContextDescendants();
         }
      }
      
      protected function notifyEventListeners(param1:_SafeCls_1884) : void
      {
         procedure(param1,this);
         if(!param1.isWindowOperationPrevented())
         {
            if(hasEventListener(param1.type))
            {
               _SafeStr_4546.dispatchEvent(param1);
            }
         }
      }
      
      private function nullEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
      }
      
      private function notifyChildren(param1:_SafeCls_1884) : void
      {
         if(_children)
         {
            for each(var _loc2_ in _children)
            {
               _loc2_.update(this,param1);
            }
         }
      }
      
      public function convertPointFromGlobalToLocalSpace(param1:Point) : void
      {
         var _loc2_:Number = param1.x;
         var _loc3_:Number = param1.y;
         if(_parent == null)
         {
            param1.x = _SafeStr_4555;
            param1.y = _SafeStr_4557;
         }
         else
         {
            _parent.getGlobalPosition(param1);
            param1.x += _SafeStr_4555;
            param1.y += _SafeStr_4557;
         }
         param1.x = _loc2_ - param1.x;
         param1.y = _loc3_ - param1.y;
      }
      
      public function convertPointFromLocalToGlobalSpace(param1:Point) : void
      {
         var _loc2_:Number = param1.x;
         var _loc3_:Number = param1.y;
         if(_parent == null)
         {
            param1.x = _SafeStr_4555;
            param1.y = _SafeStr_4557;
         }
         else
         {
            _parent.getGlobalPosition(param1);
            param1.x += _SafeStr_4555;
            param1.y += _SafeStr_4557;
         }
         param1.x += _loc2_;
         param1.y += _loc3_;
      }
      
      public function getRelativeMousePosition(param1:Point) : void
      {
         getGlobalPosition(param1);
         param1.x = _context.getDesktopWindow().mouseX - param1.x;
         param1.y = _context.getDesktopWindow().mouseY - param1.y;
      }
      
      public function getAbsoluteMousePosition(param1:Point) : void
      {
         param1.x = _context.getDesktopWindow().mouseX;
         param1.y = _context.getDesktopWindow().mouseY;
      }
      
      public function getLocalPosition(param1:Point) : void
      {
         param1.x = _SafeStr_4555;
         param1.y = _SafeStr_4557;
      }
      
      public function getLocalRectangle(param1:Rectangle) : void
      {
         param1.x = _SafeStr_4555;
         param1.y = _SafeStr_4557;
         param1.width = _SafeStr_4563;
         param1.height = _SafeStr_4567;
      }
      
      public function hitTestLocalPoint(param1:Point) : Boolean
      {
         return param1.x >= _SafeStr_4555 && param1.x < _SafeStr_4555 + _SafeStr_4563 && param1.y >= _SafeStr_4557 && param1.y < _SafeStr_4557 + _SafeStr_4567;
      }
      
      public function hitTestLocalRectangle(param1:Rectangle) : Boolean
      {
         return rectangle.intersects(param1);
      }
      
      public function validateLocalPointIntersection(param1:Point, param2:BitmapData) : Boolean
      {
         return testLocalPointHitAgainstAlpha(param1,param2,_SafeStr_5838);
      }
      
      public function get ignoreMouseEvents() : Boolean
      {
         return _ignoreMouseEvents;
      }
      
      public function getGlobalPosition(param1:Point) : void
      {
         if(_parent != null)
         {
            _parent.getGlobalPosition(param1);
            param1.x += _SafeStr_4555;
            param1.y += _SafeStr_4557;
         }
         else
         {
            param1.x = _SafeStr_4555;
            param1.y = _SafeStr_4557;
         }
      }
      
      public function setGlobalPosition(param1:Point) : void
      {
         var _loc2_:Point = new Point();
         if(_parent != null)
         {
            _parent.getGlobalPosition(_loc2_);
            _loc2_.x += _SafeStr_4555;
            _loc2_.y += _SafeStr_4557;
         }
         else
         {
            _loc2_.x = _SafeStr_4555;
            _loc2_.y = _SafeStr_4557;
         }
         x += param1.x - _loc2_.x;
         y += param1.y - _loc2_.y;
      }
      
      public function getGlobalRectangle(param1:Rectangle) : void
      {
         if(_parent != null)
         {
            _parent.getGlobalRectangle(param1);
            param1.x += _SafeStr_4555;
            param1.y += _SafeStr_4557;
         }
         else
         {
            param1.x = _SafeStr_4555;
            param1.y = _SafeStr_4557;
         }
         param1.width = _SafeStr_4563;
         param1.height = _SafeStr_4567;
      }
      
      public function setGlobalRectangle(param1:Rectangle) : void
      {
         var _loc2_:Point = new Point();
         if(_parent != null)
         {
            _parent.getGlobalPosition(_loc2_);
            _loc2_.x += _SafeStr_4555;
            _loc2_.y += _SafeStr_4557;
         }
         else
         {
            _loc2_.x = _SafeStr_4555;
            _loc2_.y = _SafeStr_4557;
         }
         setRectangle(x + (param1.x - _loc2_.x),y + (param1.y - _loc2_.y),param1.width,param1.height);
      }
      
      public function hitTestGlobalPoint(param1:Point) : Boolean
      {
         var _loc2_:Rectangle = new Rectangle();
         getGlobalRectangle(_loc2_);
         return _loc2_.containsPoint(param1);
      }
      
      public function hitTestGlobalRectangle(param1:Rectangle) : Boolean
      {
         var _loc2_:Rectangle = new Rectangle();
         getGlobalRectangle(_loc2_);
         return _loc2_.intersects(param1);
      }
      
      public function validateGlobalPointIntersection(param1:Point, param2:BitmapData) : Boolean
      {
         var _loc3_:Point = new Point();
         getGlobalPosition(_loc3_);
         _loc3_.x = param1.x - _loc3_.x;
         _loc3_.y = param1.y - _loc3_.y;
         return testLocalPointHitAgainstAlpha(_loc3_,param2,_SafeStr_5838);
      }
      
      public function getMouseRegion(param1:Rectangle) : void
      {
         var _loc2_:Rectangle = null;
         getGlobalRectangle(param1);
         if(param1.width < 0)
         {
            param1.width = 0;
         }
         if(param1.height < 0)
         {
            param1.height = 0;
         }
         if(testParamFlag(16))
         {
            _loc2_ = new Rectangle();
            _SafeCls_1728(_parent).getMouseRegion(_loc2_);
            if(param1.left < _loc2_.left)
            {
               param1.left = _loc2_.left;
            }
            if(param1.top < _loc2_.top)
            {
               param1.top = _loc2_.top;
            }
            if(param1.right > _loc2_.right)
            {
               param1.right = _loc2_.right;
            }
            if(param1.bottom > _loc2_.bottom)
            {
               param1.bottom = _loc2_.bottom;
            }
         }
      }
      
      protected function testLocalPointHitAgainstAlpha(param1:Point, param2:BitmapData, param3:uint) : Boolean
      {
         var _loc4_:BitmapData = null;
         var _loc5_:Boolean = false;
         if(_SafeStr_4563 < 1 || _SafeStr_4567 < 1)
         {
            return false;
         }
         if(_SafeStr_4832 && _SafeStr_5838 > 0)
         {
            if(!testParamFlag(16))
            {
               if(param1.x <= _SafeStr_4563 && param1.y <= _SafeStr_4567)
               {
                  _loc4_ = getGraphicContext(true).fetchDrawBuffer() as BitmapData;
                  if(_loc4_ != null)
                  {
                     _loc5_ = _loc4_.hitTest(_POINT_ZERO,param3,param1);
                  }
               }
            }
            else
            {
               _loc5_ = param2 != null ? param2.hitTest(_POINT_ZERO,param3,param1) : false;
            }
            return _loc5_;
         }
         return isInWindowBounds(param1);
      }
      
      public function isInWindowBounds(param1:Point) : Boolean
      {
         return param1.x >= 0 && param1.x < _SafeStr_4563 && param1.y >= 0 && param1.y < _SafeStr_4567;
      }
      
      public function isCapableOfUsingSharedGraphicContext() : Boolean
      {
         return true;
      }
      
      public function resolveVerticalScale() : Number
      {
         return _SafeStr_4567 / _SafeStr_5056.height;
      }
      
      public function resolveHorizontalScale() : Number
      {
         return _SafeStr_4563 / _SafeStr_5056.width;
      }
      
      public function offset(param1:Number, param2:Number) : void
      {
         setRectangle(_SafeStr_4555 + param1,_SafeStr_4557 + param2,_SafeStr_4563,_SafeStr_4567);
      }
      
      public function scale(param1:Number, param2:Number) : void
      {
         setRectangle(_SafeStr_4555,_SafeStr_4557,_SafeStr_4563 + param1,_SafeStr_4567 + param2);
      }
      
      public function scaleToAccommodateChildren() : void
      {
         var _loc9_:* = null;
         var _loc8_:Array = null;
         var _loc6_:* = 0;
         if(!_children)
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:uint = uint(param & (0x020000 | 0x024000));
         for each(_loc9_ in _children)
         {
            if(_loc9_.visible && _loc9_.x < _loc2_)
            {
               _loc7_ -= _loc9_.x - _loc2_;
               _loc2_ = _loc9_.x;
               _loc5_ = true;
            }
            if(_loc9_.visible && _loc9_.x + _loc9_.width > _loc7_)
            {
               _loc7_ = _loc9_.x + _loc9_.width;
               _loc5_ = true;
            }
            if(_loc9_.visible && _loc9_.y < _loc1_)
            {
               _loc3_ -= _loc9_.y - _loc1_;
               _loc1_ = _loc9_.y;
               _loc5_ = true;
            }
            if(_loc9_.visible && _loc9_.y + _loc9_.height > _loc3_)
            {
               _loc3_ = _loc9_.y + _loc9_.height;
               _loc5_ = true;
            }
         }
         if(_loc5_)
         {
            _loc8_ = [];
            for each(_loc9_ in _children)
            {
               _loc6_ = uint(_loc9_.param & (0xC0 | 0x0C00));
               _loc9_.setParamFlag(_loc6_,false);
               _loc8_.push(_loc6_);
            }
            if(_loc4_)
            {
               setParamFlag(_loc4_,false);
            }
            setRectangle(_SafeStr_4555 + _loc2_,_SafeStr_4557 + _loc1_,_loc7_,_loc3_);
            for each(_loc9_ in _children)
            {
               _loc9_.offset(-_loc2_,-_loc1_);
               _loc9_.setParamFlag(_loc8_.shift(),true);
            }
            if(_loc4_)
            {
               setParamFlag(_loc4_,true);
            }
         }
      }
      
      public function getStateFlag(param1:uint) : Boolean
      {
         return (_SafeStr_4597 & param1) != 0;
      }
      
      public function setStateFlag(param1:uint, param2:Boolean = true) : void
      {
         var _loc3_:uint = _SafeStr_4597;
         var _temp_1:*;
         var _temp_3:*;
         _SafeStr_4597 = param2 ? (_temp_1 = §§findproperty(_SafeStr_4597),_SafeStr_4597 = _SafeStr_4597 | param1) : (_temp_3 = §§findproperty(_SafeStr_4597),uint(_SafeStr_4597 = _SafeStr_4597 & ~param1));
         if(_SafeStr_4597 != _loc3_)
         {
            renderDynamicStyle();
            _context.invalidate(this,null,8);
         }
      }
      
      public function getStyleFlag(param1:uint) : Boolean
      {
         return (_style & param1) != 0;
      }
      
      public function setStyleFlag(param1:uint, param2:Boolean = true) : void
      {
         var _loc3_:Array = null;
         var _loc4_:WindowController = null;
         var _loc6_:* = 0;
         var _loc5_:uint = _style;
         var _temp_1:*;
         var _temp_3:*;
         _style = param2 ? (_temp_1 = §§findproperty(_style),_style = _style | param1) : (_temp_3 = §§findproperty(_style),uint(_style = _style & ~param1));
         if(_style != _loc5_)
         {
            _loc3_ = [];
            groupChildrenWithTag("_INTERNAL",_loc3_);
            _loc6_ = _loc3_.length;
            while(--_loc6_ > -1)
            {
               _loc4_ = _loc3_[_loc6_] as WindowController;
               if(_loc4_.tags.indexOf("_IGNORE_INHERITED_STYLE") == -1)
               {
                  _loc4_.style = _style;
               }
            }
            _context.invalidate(this,null,1);
         }
      }
      
      public function getParamFlag(param1:uint) : Boolean
      {
         return (_SafeStr_4575 & param1) != 0;
      }
      
      public function setParamFlag(param1:uint, param2:Boolean = true) : void
      {
         var _loc3_:uint = _SafeStr_4575;
         var _temp_1:*;
         var _temp_3:*;
         _SafeStr_4575 = param2 ? (_temp_1 = §§findproperty(_SafeStr_4575),_SafeStr_4575 = _SafeStr_4575 | param1) : (_temp_3 = §§findproperty(_SafeStr_4575),uint(_SafeStr_4575 = _SafeStr_4575 & ~param1));
         if(_SafeStr_4575 != _loc3_)
         {
            if(!(_SafeStr_4575 & 0x10))
            {
               if(!_SafeStr_4573)
               {
                  setupGraphicsContext();
                  _context.invalidate(this,null,1);
               }
            }
            else if(_SafeStr_4575 & 0x10)
            {
               if(_SafeStr_4573)
               {
                  _context.invalidate(this,null,1);
               }
            }
         }
      }
      
      protected function updateScaleRelativeToParent() : void
      {
         var _loc9_:* = 0;
         var _loc2_:* = 0;
         var _loc6_:int = 0;
         if(_parent == null)
         {
            return;
         }
         var _loc1_:Boolean = !testParamFlag(0,192);
         var _loc8_:Boolean = !testParamFlag(0,3072);
         var _loc4_:int = _SafeStr_4555;
         var _loc7_:int = _SafeStr_4557;
         var _loc3_:int = _SafeStr_4563;
         var _loc5_:int = _SafeStr_4567;
         if(_loc1_ || _loc8_)
         {
            if(_loc1_)
            {
               _loc6_ = _parent.width - _SafeStr_5286.width;
               _loc9_ = uint(_SafeStr_4575 & 0xC0);
               if(_loc9_ == 128)
               {
                  _loc3_ += _loc6_;
               }
               else if(_loc9_ == 64)
               {
                  _loc4_ += _loc6_;
               }
               else if(_loc9_ == 192)
               {
                  if(_parent.width < _loc3_ && getParamFlag(16))
                  {
                     _loc4_ = 0;
                  }
                  else
                  {
                     _loc4_ = Math.floor(_parent.width / 2) - Math.floor(_loc3_ / 2);
                  }
               }
            }
            if(_loc8_)
            {
               _loc6_ = _parent.height - _SafeStr_5286.height;
               _loc9_ = uint(_SafeStr_4575 & 0x0C00);
               if(_loc9_ == 2048)
               {
                  _loc5_ += _loc6_;
               }
               else if(_loc9_ == 1024)
               {
                  _loc7_ += _loc6_;
               }
               else if(_loc9_ == 3072)
               {
                  if(_parent.height < _loc5_ && getParamFlag(16))
                  {
                     _loc7_ = 0;
                  }
                  else
                  {
                     _loc7_ = Math.floor(_parent.height / 2) - Math.floor(_loc5_ / 2);
                  }
               }
            }
            _loc2_ = _SafeStr_4575;
            _SafeStr_4575 &= -12586177;
            setRectangle(_loc4_,_loc7_,_loc3_,_loc5_);
            _SafeStr_4575 = _loc2_;
         }
         else if(testParamFlag(32))
         {
            if(_parent != null)
            {
               _loc4_ = int(_loc4_ < 0 ? 0 : _loc4_);
               _loc7_ = int(_loc7_ < 0 ? 0 : _loc7_);
               _loc4_ -= _loc4_ + _loc3_ > _parent.width ? _loc4_ + _loc3_ - _parent.width : 0;
               _loc7_ -= _loc7_ + _loc5_ > _parent.height ? _loc7_ + _loc5_ - _parent.height : 0;
               _loc3_ -= _loc4_ + _loc3_ > _parent.width ? _loc4_ + _loc3_ - _parent.width : 0;
               _loc5_ -= _loc7_ + _loc5_ > _parent.height ? _loc7_ + _loc5_ - _parent.height : 0;
               if(_loc4_ != _SafeStr_4555 || _loc7_ != _SafeStr_4557 || _loc3_ != _SafeStr_4563 || _loc5_ != _SafeStr_4567)
               {
                  _loc2_ = _SafeStr_4575;
                  _SafeStr_4575 &= -12586177;
                  setRectangle(_loc4_,_loc7_,_loc3_,_loc5_);
                  _SafeStr_4575 = _loc2_;
               }
            }
         }
      }
      
      protected function isChildWindow() : Boolean
      {
         return _parent != context.getDesktopWindow();
      }
      
      public function destroy() : Boolean
      {
         if(_SafeStr_4597 == 1073741824)
         {
            return true;
         }
         _SafeStr_4597 = 1073741824;
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_DESTROY",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         _loc1_ = _SafeCls_1884.allocate("WE_DESTROYED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         dispose();
         return true;
      }
      
      public function minimize() : Boolean
      {
         if(_SafeStr_4597 & 0x40)
         {
            return false;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_MINIMIZE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(64,true);
         _loc1_ = _SafeCls_1884.allocate("WE_MINIMIZED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function maximize() : Boolean
      {
         if(_SafeStr_4597 & 0x40)
         {
            return false;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_MAXIMIZE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(64,true);
         _loc1_ = _SafeCls_1884.allocate("WE_MAXIMIZED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function restore() : Boolean
      {
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_RESTORE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(64,false);
         _loc1_ = _SafeCls_1884.allocate("WE_RESTORED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function activate() : Boolean
      {
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_ACTIVATE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(1,true);
         _loc1_ = _SafeCls_1884.allocate("WE_ACTIVATED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function deactivate() : Boolean
      {
         if(!getStateFlag(1))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_DEACTIVATE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(1,false);
         _loc1_ = _SafeCls_1884.allocate("WE_DEACTIVATED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function lock() : Boolean
      {
         if(getStateFlag(64))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_LOCK",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(64,true);
         _loc1_ = _SafeCls_1884.allocate("WE_LOCKED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function unlock() : Boolean
      {
         if(!getStateFlag(64))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_UNLOCK",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(64,false);
         _loc1_ = _SafeCls_1884.allocate("WE_UNLOCKED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function enable() : Boolean
      {
         if(!getStateFlag(32))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_ENABLE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(32,false);
         _loc1_ = _SafeCls_1884.allocate("WE_ENABLED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function disable() : Boolean
      {
         if(getStateFlag(32))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_DISABLE",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(32,true);
         _loc1_ = _SafeCls_1884.allocate("WE_DISABLED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function focus() : Boolean
      {
         if(getStateFlag(2))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_FOCUS",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(2,true);
         _loc1_ = _SafeCls_1884.allocate("WE_FOCUSED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function unfocus() : Boolean
      {
         if(!getStateFlag(2))
         {
            return true;
         }
         var _loc1_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_UNFOCUS",this,null);
         update(this,_loc1_);
         if(_loc1_.isDefaultPrevented())
         {
            _loc1_.recycle();
            return false;
         }
         _loc1_.recycle();
         setStateFlag(2,false);
         _loc1_ = _SafeCls_1884.allocate("WE_UNFOCUSED",this,null);
         update(this,_loc1_);
         _loc1_.recycle();
         return true;
      }
      
      public function getChildUnderPoint(param1:Point) : _SafeCls_1728
      {
         var _loc3_:Rectangle = null;
         var _loc5_:_SafeCls_1728 = null;
         var _loc4_:Boolean = false;
         if(_SafeStr_5208)
         {
            _loc3_ = new Rectangle();
            getMouseRegion(_loc3_);
            _loc4_ = _loc3_.containsPoint(param1);
            var _loc2_:uint = uint(numChildren);
            if(_loc4_)
            {
               while(_loc2_ > 0)
               {
                  _loc5_ = WindowController(_children[_loc2_ - 1]).getChildUnderPoint(param1);
                  if(_loc5_ != null)
                  {
                     return _loc5_;
                  }
                  _loc2_--;
               }
            }
            if(validateGlobalPointIntersection(param1,null))
            {
               return this;
            }
         }
         return null;
      }
      
      public function groupChildrenUnderPoint(param1:Point, param2:Array) : void
      {
         var _loc3_:* = null;
         if(_SafeStr_5208)
         {
            if(param1.x >= _SafeStr_4555 && param1.x < _SafeStr_4555 + _SafeStr_4563 && param1.y >= _SafeStr_4557 && param1.y < _SafeStr_4557 + _SafeStr_4567)
            {
               param2.push(this);
               if(_children)
               {
                  param1.offset(-_SafeStr_4555,-_SafeStr_4557);
                  for each(_loc3_ in _children)
                  {
                     _loc3_.groupChildrenUnderPoint(param1,param2);
                  }
                  param1.offset(_SafeStr_4555,_SafeStr_4557);
               }
            }
            else if(!_SafeStr_6585)
            {
               if(_children)
               {
                  param1.offset(-_SafeStr_4555,-_SafeStr_4557);
                  for each(_loc3_ in _children)
                  {
                     _loc3_.groupChildrenUnderPoint(param1,param2);
                  }
                  param1.offset(_SafeStr_4555,_SafeStr_4557);
               }
            }
         }
      }
      
      public function groupParameterFilteredChildrenUnderPoint(param1:Point, param2:Array, param3:uint = 0) : void
      {
         var _loc4_:* = null;
         if(_SafeStr_5208)
         {
            if(param1.x >= _SafeStr_4555 && param1.x < _SafeStr_4555 + _SafeStr_4563 && param1.y >= _SafeStr_4557 && param1.y < _SafeStr_4557 + _SafeStr_4567)
            {
               if((_SafeStr_4575 & param3) == param3)
               {
                  param2.push(this);
               }
               if(_children)
               {
                  param1.offset(-_SafeStr_4555,-_SafeStr_4557);
                  for each(_loc4_ in _children)
                  {
                     _loc4_.groupParameterFilteredChildrenUnderPoint(param1,param2,param3);
                  }
                  param1.offset(_SafeStr_4555,_SafeStr_4557);
               }
            }
            else if(!_SafeStr_6585)
            {
               if(_children)
               {
                  param1.offset(-_SafeStr_4555,-_SafeStr_4557);
                  for each(_loc4_ in _children)
                  {
                     _loc4_.groupParameterFilteredChildrenUnderPoint(param1,param2,param3);
                  }
                  param1.offset(_SafeStr_4555,_SafeStr_4557);
               }
            }
         }
      }
      
      public function addEventListener(param1:String, param2:Function, param3:int = 0) : void
      {
         if(!_disposed)
         {
            if(!_SafeStr_4546)
            {
               _SafeStr_4546 = new WindowEventDispatcher(this);
            }
            _SafeStr_4546.addEventListener(param1,param2,param3);
         }
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _disposed || !_SafeStr_4546 ? false : _SafeStr_4546.hasEventListener(param1);
      }
      
      public function removeEventListener(param1:String, param2:Function) : void
      {
         if(!_disposed && _SafeStr_4546)
         {
            _SafeStr_4546.removeEventListener(param1,param2);
         }
      }
      
      public function get children() : Vector.<_SafeCls_1728>
      {
         return _children;
      }
      
      public function get numChildren() : int
      {
         return _children ? _children.length : 0;
      }
      
      public function populate(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         if(!_children)
         {
            _children = new Vector.<_SafeCls_1728>();
         }
         for each(var _loc3_ in param1)
         {
            if(_loc3_ && _loc3_.parent != this)
            {
               _children.push(_loc3_);
               _loc3_.parent = this;
               _loc2_ ||= _loc3_.hasGraphicsContext();
            }
         }
         if(_SafeStr_6745 || _loc2_)
         {
            setupGraphicsContext();
         }
      }
      
      public function addChild(param1:_SafeCls_1728) : _SafeCls_1728
      {
         var _loc2_:WindowController = WindowController(param1);
         if(_loc2_.parent != null)
         {
            WindowController(_loc2_.parent).removeChild(_loc2_);
         }
         if(!_children)
         {
            _children = new Vector.<_SafeCls_1728>();
         }
         _children.push(_loc2_);
         _loc2_.parent = this;
         if(_SafeStr_6745 || _loc2_.hasGraphicsContext())
         {
            setupGraphicsContext();
            if(_loc2_.getGraphicContext(true).parent != _SafeStr_4573)
            {
               _SafeStr_4573.addChildContext(_loc2_.getGraphicContext(true));
            }
         }
         var _loc3_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_CHILD_ADDED",this,param1);
         update(this,_loc3_);
         _loc3_.recycle();
         return param1;
      }
      
      public function addChildAt(param1:_SafeCls_1728, param2:int) : _SafeCls_1728
      {
         var _loc3_:WindowController = WindowController(param1);
         if(_loc3_.parent != null)
         {
            WindowController(_loc3_.parent).removeChild(_loc3_);
         }
         if(!_children)
         {
            _children = new Vector.<_SafeCls_1728>();
         }
         _children.splice(param2,0,_loc3_);
         _loc3_.parent = this;
         if(_SafeStr_6745 || _loc3_.hasGraphicsContext())
         {
            setupGraphicsContext();
            if(_loc3_.getGraphicContext(true).parent != _SafeStr_4573)
            {
               _SafeStr_4573.addChildContextAt(_loc3_.getGraphicContext(true),param2);
            }
         }
         var _loc4_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_CHILD_ADDED",this,param1);
         update(this,_loc4_);
         _loc4_.recycle();
         return param1;
      }
      
      public function getChildAt(param1:int) : _SafeCls_1728
      {
         return _children ? (param1 < _children.length && param1 > -1 ? _children[param1] : null) : null;
      }
      
      public function getChildByID(param1:int) : _SafeCls_1728
      {
         if(_children)
         {
            for each(var _loc2_ in _children)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getChildByName(param1:String) : _SafeCls_1728
      {
         if(_lookupCache != null && param1 in _lookupCache)
         {
            return _lookupCache[param1];
         }
         if(_children)
         {
            for each(var _loc2_ in _children)
            {
               if(_loc2_.name == param1)
               {
                  if(_lookupCache != null)
                  {
                     _lookupCache[param1] = _loc2_;
                  }
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function enableLookupCache() : void
      {
         if(_lookupCache == null)
         {
            _lookupCache = new Dictionary();
         }
      }
      
      public function findChildByName(param1:String) : _SafeCls_1728
      {
         var _loc2_:WindowController = null;
         if(_lookupCache != null && param1 in _lookupCache)
         {
            return _lookupCache[param1];
         }
         if(_children)
         {
            for each(_loc2_ in _children)
            {
               if(_loc2_.name == param1)
               {
                  if(_lookupCache != null)
                  {
                     _lookupCache[param1] = _loc2_;
                  }
                  return _loc2_;
               }
            }
            for each(_loc2_ in _children)
            {
               _loc2_ = _loc2_.findChildByName(param1) as WindowController;
               if(_loc2_)
               {
                  if(_lookupCache != null)
                  {
                     _lookupCache[param1] = _loc2_;
                  }
                  return _loc2_ as _SafeCls_1728;
               }
            }
         }
         return null;
      }
      
      public function getChildByTag(param1:String) : _SafeCls_1728
      {
         if(_children)
         {
            for each(var _loc2_ in _children)
            {
               if(_loc2_.tags.indexOf(param1) > -1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function findChildByTag(param1:String) : _SafeCls_1728
      {
         if(_SafeStr_5149 && _SafeStr_5149.indexOf(param1) > -1)
         {
            return this;
         }
         var _loc2_:WindowController = WindowController(getChildByTag(param1));
         if(_loc2_ == null && _children)
         {
            for each(_loc2_ in _children)
            {
               _loc2_ = _loc2_.findChildByTag(param1) as WindowController;
               if(_loc2_ != null)
               {
                  break;
               }
            }
         }
         return _loc2_ as _SafeCls_1728;
      }
      
      public function windowIsChild(param1:_SafeCls_1728) : Boolean
      {
         if(this == param1)
         {
            return true;
         }
         if(_children)
         {
            for each(var _loc2_ in _children)
            {
               if(_loc2_.windowIsChild(param1))
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getChildIndex(param1:_SafeCls_1728) : int
      {
         return _children ? _children.indexOf(param1) : -1;
      }
      
      public function removeChild(param1:_SafeCls_1728) : _SafeCls_1728
      {
         if(!_children)
         {
            return null;
         }
         var _loc3_:int = _children.indexOf(param1);
         if(_loc3_ < 0)
         {
            return null;
         }
         _children.splice(_loc3_,1);
         param1.parent = null;
         var _loc2_:IGraphicContextHost = param1 as IGraphicContextHost;
         if(_loc2_ && _loc2_.hasGraphicsContext())
         {
            _SafeStr_4573.removeChildContext(_loc2_.getGraphicContext(true));
         }
         var _loc4_:_SafeCls_1884 = _SafeCls_1884.allocate("WE_CHILD_REMOVED",this,param1);
         update(this,_loc4_);
         _loc4_.recycle();
         return param1;
      }
      
      public function removeChildAt(param1:int) : _SafeCls_1728
      {
         return removeChild(getChildAt(param1));
      }
      
      public function setChildIndex(param1:_SafeCls_1728, param2:int) : void
      {
         var _loc4_:WindowController = null;
         if(!_children)
         {
            return;
         }
         var _loc3_:int = _children.indexOf(param1);
         if(_loc3_ > -1 && param2 != _loc3_)
         {
            _children.splice(_loc3_,1);
            _children.splice(param2,0,param1);
            _loc4_ = WindowController(param1);
            if(_loc4_.hasGraphicsContext())
            {
               _SafeStr_4573.setChildContextIndex(_loc4_.getGraphicContext(true),getChildIndex(_loc4_));
            }
         }
      }
      
      public function swapChildren(param1:_SafeCls_1728, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:_SafeCls_1728 = null;
         var _loc4_:int = 0;
         if(!_children)
         {
            return;
         }
         if(param1 != null && param2 != null && param1 != param2)
         {
            _loc3_ = _children.indexOf(param1);
            if(_loc3_ < 0)
            {
               return;
            }
            _loc6_ = _children.indexOf(param2);
            if(_loc6_ < 0)
            {
               return;
            }
            if(_loc6_ < _loc3_)
            {
               _loc5_ = param1;
               param1 = param2;
               param2 = _loc5_;
               _loc4_ = _loc3_;
               _loc3_ = _loc6_;
               _loc6_ = _loc4_;
            }
            _children.splice(_loc6_,1);
            _children.splice(_loc3_,1);
            _children.splice(_loc3_,0,param2);
            _children.splice(_loc6_,0,param1);
            if(WindowController(param1).hasGraphicsContext() || Boolean(WindowController(param2).hasGraphicsContext()))
            {
               _SafeStr_4573.swapChildContexts(WindowController(param1).getGraphicContext(true),WindowController(param2).getGraphicContext(true));
            }
         }
      }
      
      public function swapChildrenAt(param1:int, param2:int) : void
      {
         if(!_children)
         {
            return;
         }
         swapChildren(_children[param1],_children[param2]);
         _SafeStr_4573.swapChildContextsAt(param1,param2);
      }
      
      public function groupChildrenWithID(param1:uint, param2:Array, param3:int = 0) : uint
      {
         var _loc5_:* = null;
         if(!_children)
         {
            return 0;
         }
         var _loc4_:uint = 0;
         for each(_loc5_ in _children)
         {
            if(_loc5_.id == param1)
            {
               param2.push(_loc5_);
               _loc4_++;
            }
            if(param3 > 0 || param3 < 0)
            {
               param3--;
               _loc4_ += _loc5_.groupChildrenWithID(param1,param2,param3);
            }
         }
         return _loc4_;
      }
      
      public function groupChildrenWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         var _loc5_:* = null;
         if(!_children)
         {
            return 0;
         }
         var _loc4_:uint = 0;
         for each(_loc5_ in _children)
         {
            if(_loc5_.tags.indexOf(param1) > -1)
            {
               param2.push(_loc5_);
               _loc4_++;
            }
            if(param3 > 0 || param3 < 0)
            {
               _loc4_ += _loc5_.groupChildrenWithTag(param1,param2,param3 - 1);
            }
         }
         return _loc4_;
      }
      
      public function findParentByName(param1:String) : _SafeCls_1728
      {
         if(_name == param1)
         {
            return this;
         }
         if(_parent != null)
         {
            if(_parent.name == param1)
            {
               return _parent;
            }
            return _parent.findParentByName(param1);
         }
         return null;
      }
      
      protected function requiresOwnGraphicContext() : Boolean
      {
         var _loc1_:* = null;
         if(testParamFlag(16))
         {
            if(_children)
            {
               for each(_loc1_ in _children)
               {
                  if(_loc1_.requiresOwnGraphicContext())
                  {
                     return true;
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      public function createProperty(param1:String, param2:Object) : PropertyStruct
      {
         return _SafeStr_7189._SafeStr_4547(param1).withValue(param2);
      }
      
      public function getDefaultProperty(param1:String) : PropertyStruct
      {
         return _SafeStr_7189._SafeStr_4547(param1);
      }
      
      public function isEnabled() : Boolean
      {
         return !getStateFlag(32);
      }
      
      public function enableChildren(param1:Boolean, param2:Array) : void
      {
         var _loc4_:_SafeCls_1728 = null;
         for each(var _loc3_ in param2)
         {
            _loc4_ = this.findChildByName(_loc3_);
            if(_loc4_ != null)
            {
               if(param1)
               {
                  _loc4_.enable();
               }
               else
               {
                  _loc4_.disable();
               }
            }
         }
      }
      
      public function activateChildren(param1:Boolean, param2:Array) : void
      {
         var _loc4_:_SafeCls_1728 = null;
         for each(var _loc3_ in param2)
         {
            _loc4_ = this.findChildByName(_loc3_);
            if(_loc4_ != null)
            {
               if(param1)
               {
                  _loc4_.activate();
               }
               else
               {
                  _loc4_.deactivate();
               }
            }
         }
      }
      
      public function setVisibleChildren(param1:Boolean, param2:Array) : void
      {
         var _loc4_:_SafeCls_1728 = null;
         for each(var _loc3_ in param2)
         {
            _loc4_ = this.findChildByName(_loc3_);
            if(_loc4_ != null)
            {
               _loc4_.visible = param1;
            }
         }
      }
      
      public function set immediateClickMode(param1:Boolean) : void
      {
         var _loc2_:IGraphicContext = null;
         if(param1 != _immediateClickMode)
         {
            _immediateClickMode = param1;
            _loc2_ = getGraphicContext(false);
            if(_loc2_)
            {
               if(_immediateClickMode)
               {
                  _loc2_.mouse = true;
                  _loc2_.addEventListener("click",immediateClickHandler);
               }
               else
               {
                  _loc2_.mouse = false;
                  _loc2_.removeEventListener("click",immediateClickHandler);
               }
            }
         }
      }
      
      protected function immediateClickHandler(param1:Event) : void
      {
         var _loc5_:_SafeCls_1728 = null;
         var _loc2_:MouseEvent = param1 as MouseEvent;
         var _loc6_:Point = new Point(_loc2_.stageX,_loc2_.stageY);
         var _loc3_:Array = [];
         desktop.groupChildrenUnderPoint(_loc6_,_loc3_);
         while(_loc3_.length > 0)
         {
            _loc5_ = _loc3_.pop();
            if(_loc5_ == this)
            {
               break;
            }
            if(_loc5_.getParamFlag(1))
            {
               return;
            }
         }
         getRelativeMousePosition(_loc6_);
         var _loc4_:_SafeCls_1884 = WindowMouseEvent.allocate("WME_CLICK",this,null,_loc6_.x,_loc6_.y,_loc2_.stageX,_loc2_.stageY,_loc2_.altKey,_loc2_.ctrlKey,_loc2_.shiftKey,_loc2_.buttonDown,_loc2_.delta);
         if(_SafeStr_4546)
         {
            _SafeStr_4546.dispatchEvent(_loc4_);
         }
         if(!_loc4_.isWindowOperationPrevented())
         {
            if(procedure != null)
            {
               procedure(_loc4_,this);
            }
         }
         param1.stopImmediatePropagation();
         _loc4_.recycle();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2116 = "_-M1Z"
 * @identifier _SafeCls_2733 = "_-Mo"
 * @identifier _SafeCls_2995 = "_-hH"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4563 = "_-11l"
 * @identifier _SafeStr_4567 = "_-92k"
 * @identifier _SafeStr_4573 = "_-os"
 * @identifier _SafeStr_4575 = "_-R1F"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4599 = "_-A2W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4832 = "_-02L"
 * @identifier _SafeStr_4861 = "_-B1c"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4879 = "_-72b"
 * @identifier _SafeStr_5056 = "_-Y2b"
 * @identifier _SafeStr_5144 = "_-o1I"
 * @identifier _SafeStr_5149 = "_-9C"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_5286 = "_-dy"
 * @identifier _SafeStr_5479 = "_-A1r"
 * @identifier _SafeStr_5594 = "_-S2G"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_5838 = "_-IV"
 * @identifier _SafeStr_6133 = "_-52g"
 * @identifier _SafeStr_6205 = "_-W16"
 * @identifier _SafeStr_6585 = "_-Jr"
 * @identifier _SafeStr_6656 = "_-ZT"
 * @identifier _SafeStr_6745 = "_-W17"
 * @identifier _SafeStr_7189 = "_-Q1C"
 * @identifier _SafeStr_8593 = "_-s1z"
 * @identifier _SafeStr_8872 = "_-4T"
 * @identifier _SafeStr_9779 = "_-U21"
 * @identifier _SafeStr_9918 = "_-J2g"
 */
