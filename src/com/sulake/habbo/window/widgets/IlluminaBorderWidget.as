package com.sulake.habbo.window.widgets
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class IlluminaBorderWidget implements IIlluminaBorderWidget
   {
      
      public static const TYPE:String = "illumina_border";
      
      public static const BORDER_STYLE_ILLUMINA_LIGHT:String = "illumina_light";
      
      public static const BORDER_STYLE_ILLUMINA_DARK:String = "illumina_dark";
      
      public static const BORDER_STYLE_KEY:String = "illumina_border:border_style";
      
      private static const CONTENT_CHILD_KEY:String = "illumina_border:content_child";
      
      private static const CONTENT_PADDING_KEY:String = "illumina_border:content_padding";
      
      private static const SIDE_PADDING_KEY:String = "illumina_border:side_padding";
      
      private static const CHILD_MARGIN_KEY:String = "illumina_border:child_margin";
      
      private static const TOP_LEFT_CHILD_KEY:String = "illumina_border:top_left_child";
      
      private static const TOP_CENTER_CHILD_KEY:String = "illumina_border:top_center_child";
      
      private static const TOP_RIGHT_CHILD_KEY:String = "illumina_border:top_right_child";
      
      private static const BOTTOM_LEFT_CHILD_KEY:String = "illumina_border:bottom_left_child";
      
      private static const BOTTOM_CENTER_CHILD_KEY:String = "illumina_border:bottom_center_child";
      
      private static const BOTTOM_RIGHT_CHILD_KEY:String = "illumina_border:bottom_right_child";
      
      private static const LANDING_VIEW_MODE_KEY:String = "illumina_border:landing_view_mode";
      
      private static const TOP_LEFT:String = "top_left";
      
      private static const TOP:String = "top_center";
      
      private static const TOP_RIGHT:String = "top_right";
      
      private static const RIGHT:String = "center_right";
      
      private static const BOTTOM_RIGHT:String = "bottom_right";
      
      private static const BOTTOM:String = "bottom_center";
      
      private static const BOTTOM_LEFT:String = "bottom_left";
      
      private static const _SafeStr_10087:String = "center_left";
      
      public static const BORDER_STYLES:Array = ["illumina_light","illumina_dark"];
      
      private static const CONTENT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:content_child","","String");
      
      private static const CONTENT_PADDING_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:content_padding",5,"uint");
      
      private static const SIDE_PADDING_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:side_padding",15,"uint");
      
      private static const CHILD_MARGIN_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:child_margin",3,"uint");
      
      private static const TOP_LEFT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:top_left_child","","String");
      
      private static const TOP_CENTER_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:top_center_child","","String");
      
      private static const TOP_RIGHT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:top_right_child","","String");
      
      private static const BOTTOM_LEFT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:bottom_left_child","","String");
      
      private static const BOTTOM_CENTER_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:bottom_center_child","","String");
      
      private static const BOTTOM_RIGHT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:bottom_right_child","","String");
      
      private static const LANDING_VIEW_MODE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:landing_view_mode",false,"Boolean");
      
      private static const MATRIX:Matrix = new Matrix();
      
      private static const BORDER_PIECES:Array = ["top_left","top_center","top_right","center_right","bottom_right","bottom_center","bottom_left","center_left"];
      
      private var _borderPieces:Dictionary;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_4644:_SafeCls_2133;
      
      private var _SafeStr_4914:BitmapData;
      
      private var _children:_SafeCls_1828;
      
      private var _settingProperties:Boolean = false;
      
      private var _SafeStr_5338:Boolean = false;
      
      private var _SafeStr_7862:String;
      
      private var _SafeStr_6364:String = String(CONTENT_CHILD_DEFAULT.value);
      
      private var _SafeStr_6427:uint = uint(CONTENT_PADDING_DEFAULT.value);
      
      private var _SafeStr_6456:uint = uint(SIDE_PADDING_DEFAULT.value);
      
      private var _childMargin:uint = uint(CHILD_MARGIN_DEFAULT.value);
      
      private var _SafeStr_6398:String = String(TOP_LEFT_CHILD_DEFAULT.value);
      
      private var _SafeStr_6215:String = String(TOP_CENTER_CHILD_DEFAULT.value);
      
      private var _SafeStr_6169:String = String(TOP_RIGHT_CHILD_DEFAULT.value);
      
      private var _SafeStr_6368:String = String(BOTTOM_LEFT_CHILD_DEFAULT.value);
      
      private var _SafeStr_6298:String = String(BOTTOM_CENTER_CHILD_DEFAULT.value);
      
      private var _SafeStr_6448:String = String(BOTTOM_RIGHT_CHILD_DEFAULT.value);
      
      private var _landingViewMode:Boolean = Boolean(LANDING_VIEW_MODE_DEFAULT.value);
      
      public function IlluminaBorderWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("illumina_border_xml").content as XML) as _SafeCls_1828;
         _SafeStr_4644 = _SafeStr_4667.getChildByName("canvas") as _SafeCls_2133;
         _children = _SafeStr_4667.getChildByName("children") as _SafeCls_1828;
         borderStyle = String(_SafeStr_4738.getDefaultProperty("illumina_border:border_style").value);
         _SafeStr_4738.addEventListener("WE_RESIZE",onChange);
         _SafeStr_4738.addEventListener("WE_RESIZED",onChange);
         _children.addEventListener("WE_CHILD_ADDED",onChange);
         _children.addEventListener("WE_CHILD_REMOVED",onChange);
         _children.addEventListener("WE_CHILD_RELOCATED",onChange);
         _children.addEventListener("WE_CHILD_RESIZED",onChange);
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      private function onChange(param1:_SafeCls_1884) : void
      {
         refresh();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4914 != null)
            {
               _SafeStr_4914.dispose();
               _SafeStr_4914 = null;
            }
            if(_SafeStr_4644 != null)
            {
               _SafeStr_4644.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_4644.removeEventListener("WE_RESIZED",onChange);
               _SafeStr_4644 = null;
            }
            if(_children != null)
            {
               _children.removeEventListener("WE_CHILD_ADDED",onChange);
               _children.removeEventListener("WE_CHILD_REMOVED",onChange);
               _children.removeEventListener("WE_CHILD_RELOCATED",onChange);
               _children.removeEventListener("WE_CHILD_RESIZED",onChange);
               _children = null;
            }
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            _borderPieces = null;
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return _children.iterator;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(_SafeStr_4738.createProperty("illumina_border:border_style",_SafeStr_7862));
         _loc1_.push(CONTENT_CHILD_DEFAULT.withValue(_SafeStr_6364));
         _loc1_.push(CONTENT_PADDING_DEFAULT.withValue(_SafeStr_6427));
         _loc1_.push(SIDE_PADDING_DEFAULT.withValue(_SafeStr_6456));
         _loc1_.push(CHILD_MARGIN_DEFAULT.withValue(_childMargin));
         _loc1_.push(TOP_LEFT_CHILD_DEFAULT.withValue(_SafeStr_6398));
         _loc1_.push(TOP_CENTER_CHILD_DEFAULT.withValue(_SafeStr_6215));
         _loc1_.push(TOP_RIGHT_CHILD_DEFAULT.withValue(_SafeStr_6169));
         _loc1_.push(BOTTOM_LEFT_CHILD_DEFAULT.withValue(_SafeStr_6368));
         _loc1_.push(BOTTOM_CENTER_CHILD_DEFAULT.withValue(_SafeStr_6298));
         _loc1_.push(BOTTOM_RIGHT_CHILD_DEFAULT.withValue(_SafeStr_6448));
         _loc1_.push(LANDING_VIEW_MODE_DEFAULT.withValue(_landingViewMode));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         _settingProperties = true;
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "illumina_border:border_style":
                  borderStyle = String(_loc2_.value);
                  break;
               case "illumina_border:content_child":
                  contentChild = String(_loc2_.value);
                  break;
               case "illumina_border:content_padding":
                  contentPadding = uint(_loc2_.value);
                  break;
               case "illumina_border:side_padding":
                  sidePadding = uint(_loc2_.value);
                  break;
               case "illumina_border:child_margin":
                  childMargin = uint(_loc2_.value);
                  break;
               case "illumina_border:top_left_child":
                  topLeftChild = String(_loc2_.value);
                  break;
               case "illumina_border:top_center_child":
                  topCenterChild = String(_loc2_.value);
                  break;
               case "illumina_border:top_right_child":
                  topRightChild = String(_loc2_.value);
                  break;
               case "illumina_border:bottom_left_child":
                  bottomLeftChild = String(_loc2_.value);
                  break;
               case "illumina_border:bottom_center_child":
                  bottomCenterChild = String(_loc2_.value);
                  break;
               case "illumina_border:bottom_right_child":
                  bottomRightChild = String(_loc2_.value);
                  break;
               case "illumina_border:landing_view_mode":
                  landingViewMode = Boolean(_loc2_.value);
            }
         }
         _settingProperties = false;
         refresh();
      }
      
      public function get borderStyle() : String
      {
         return _SafeStr_7862;
      }
      
      public function set borderStyle(param1:String) : void
      {
         _SafeStr_7862 = param1;
         _borderPieces = new Dictionary();
         for each(var _loc2_ in BORDER_PIECES)
         {
            _borderPieces[_loc2_] = _windowManager.assets.getAssetByName(_SafeStr_7862 + "_border_" + _loc2_);
         }
         refresh();
      }
      
      public function get contentChild() : String
      {
         return _SafeStr_6364;
      }
      
      public function set contentChild(param1:String) : void
      {
         _SafeStr_6364 = param1 ?? "";
         refresh();
      }
      
      public function get contentPadding() : uint
      {
         return _SafeStr_6427;
      }
      
      public function set contentPadding(param1:uint) : void
      {
         _SafeStr_6427 = param1;
         refresh();
      }
      
      public function get sidePadding() : uint
      {
         return _SafeStr_6456;
      }
      
      public function set sidePadding(param1:uint) : void
      {
         _SafeStr_6456 = param1;
         refresh();
      }
      
      public function get childMargin() : uint
      {
         return _childMargin;
      }
      
      public function set childMargin(param1:uint) : void
      {
         _childMargin = param1;
         refresh();
      }
      
      public function get topLeftChild() : String
      {
         return _SafeStr_6398;
      }
      
      public function set topLeftChild(param1:String) : void
      {
         _SafeStr_6398 = param1 ?? "";
         refresh();
      }
      
      public function get topCenterChild() : String
      {
         return _SafeStr_6215;
      }
      
      public function set topCenterChild(param1:String) : void
      {
         _SafeStr_6215 = param1 ?? "";
         refresh();
      }
      
      public function get topRightChild() : String
      {
         return _SafeStr_6169;
      }
      
      public function set topRightChild(param1:String) : void
      {
         _SafeStr_6169 = param1 ?? "";
         refresh();
      }
      
      public function get bottomLeftChild() : String
      {
         return _SafeStr_6368;
      }
      
      public function set bottomLeftChild(param1:String) : void
      {
         _SafeStr_6368 = param1 ?? "";
         refresh();
      }
      
      public function get bottomCenterChild() : String
      {
         return _SafeStr_6298;
      }
      
      public function set bottomCenterChild(param1:String) : void
      {
         _SafeStr_6298 = param1 ?? "";
         refresh();
      }
      
      public function get bottomRightChild() : String
      {
         return _SafeStr_6448;
      }
      
      public function set bottomRightChild(param1:String) : void
      {
         _SafeStr_6448 = param1 ?? "";
         refresh();
      }
      
      public function get landingViewMode() : Boolean
      {
         return _landingViewMode;
      }
      
      public function set landingViewMode(param1:Boolean) : void
      {
         _landingViewMode = param1;
         refresh();
      }
      
      private function getPiece(param1:String) : BitmapDataAsset
      {
         return _borderPieces[param1];
      }
      
      private function getChildHeight(param1:String) : int
      {
         var _loc2_:_SafeCls_1728 = _children.getChildByName(param1);
         return param1 != null && param1.length > 0 && _loc2_ != null ? _loc2_.height : 0;
      }
      
      private function get topPadding() : int
      {
         return Math.max(getChildHeight(_SafeStr_6215),Math.max(getChildHeight(_SafeStr_6398),getChildHeight(_SafeStr_6169))) / 2;
      }
      
      private function get bottomPadding() : int
      {
         return Math.max(getChildHeight(_SafeStr_6298),Math.max(getChildHeight(_SafeStr_6368),getChildHeight(_SafeStr_6448))) / 2;
      }
      
      private function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:BitmapDataAsset = null;
         var _loc6_:BitmapData = null;
         var _loc13_:Rectangle = null;
         var _loc4_:Rectangle = null;
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         if(_settingProperties || _SafeStr_5338 || disposed)
         {
            return;
         }
         _SafeStr_4667.limits.setEmpty();
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
         var _loc2_:_SafeCls_1728 = _children.getChildByName(_SafeStr_6364);
         if(_loc2_ != null)
         {
            _loc3_ = Math.max(1,_loc2_.width + 2 * _SafeStr_6427);
            _loc9_ = Math.max(1,_loc2_.height + 2 * _SafeStr_6427 + topPadding + bottomPadding);
            _SafeStr_5338 = true;
            if(_SafeStr_4738.testParamFlag(131072))
            {
               _SafeStr_4667.limits.minWidth = _loc3_;
               _SafeStr_4667.limits.minHeight = _loc9_;
            }
            if(_SafeStr_4738.testParamFlag(147456))
            {
               _SafeStr_4667.limits.minWidth = _loc3_;
               _SafeStr_4667.limits.minHeight = _loc9_;
               _SafeStr_4667.limits.maxWidth = _loc3_;
               _SafeStr_4667.limits.maxHeight = _loc9_;
            }
            _SafeStr_5338 = false;
         }
         if(_SafeStr_4914 == null || _SafeStr_4914.width != _SafeStr_4667.width || _SafeStr_4914.height != _SafeStr_4667.height)
         {
            _SafeStr_4644.width = _SafeStr_4667.width;
            _SafeStr_4644.height = _SafeStr_4667.height;
            _children.width = _SafeStr_4667.width;
            _children.height = _SafeStr_4667.height;
            if(_SafeStr_4914 != null)
            {
               _SafeStr_4914.dispose();
            }
            _SafeStr_4914 = new BitmapData(_SafeStr_4644.width,_SafeStr_4644.height,true,0);
            _SafeStr_4644.bitmap = _SafeStr_4914;
         }
         var _loc12_:Rectangle = _SafeStr_4644.rectangle;
         _loc12_.y = _loc12_.y + topPadding;
         _loc12_.height -= topPadding + bottomPadding;
         _SafeStr_4914.lock();
         _SafeStr_4914.fillRect(new Rectangle(0,0,_SafeStr_4644.width,_SafeStr_4644.height),0);
         for(var _loc5_ in _borderPieces)
         {
            _loc10_ = getPiece(_loc5_);
            if(!(_loc10_ == null || _landingViewMode && (_loc5_ == "top_left" || _loc5_ == "center_left" || _loc5_ == "bottom_left")))
            {
               _loc6_ = _loc10_.content as BitmapData;
               _loc13_ = _loc10_.rectangle;
               _loc4_ = new Rectangle(_loc12_.x,_loc12_.y,_loc13_.width,_loc13_.height);
               switch(_loc5_)
               {
                  case "top_center":
                     _loc4_.x += getPiece("top_left").rectangle.width;
                     _loc4_.width = _loc12_.width - getPiece("top_left").rectangle.width - getPiece("top_right").rectangle.width;
                     break;
                  case "top_right":
                     _loc4_.x += _loc12_.width - _loc13_.width;
                     break;
                  case "center_right":
                     _loc4_.x += _loc12_.width - _loc13_.width;
                     _loc4_.y += getPiece("top_right").rectangle.height;
                     _loc4_.height = _loc12_.height - getPiece("top_right").rectangle.height - getPiece("bottom_right").rectangle.height;
                     break;
                  case "bottom_right":
                     _loc4_.x += _loc12_.width - _loc13_.width;
                     _loc4_.y += _loc12_.height - _loc13_.height;
                     break;
                  case "bottom_center":
                     _loc4_.x += getPiece("bottom_left").rectangle.width;
                     _loc4_.y += _loc12_.height - _loc13_.height;
                     _loc4_.width = _loc12_.width - getPiece("bottom_left").rectangle.width - getPiece("bottom_right").rectangle.width;
                     if(_landingViewMode)
                     {
                        _loc1_ = _loc4_.width / 2;
                        _loc4_.x += _loc1_;
                        _loc4_.width -= _loc1_;
                     }
                     break;
                  case "bottom_left":
                     _loc4_.y += _loc12_.height - _loc13_.height;
                     break;
                  case "center_left":
                     _loc4_.y += getPiece("top_left").rectangle.height;
                     _loc4_.height = _loc12_.height - getPiece("top_left").rectangle.height - getPiece("bottom_left").rectangle.height;
                     break;
                  case "top_left":
                     break;
                  default:
                     continue;
               }
               MATRIX.a = _loc4_.width / _loc13_.width;
               MATRIX.d = _loc4_.height / _loc13_.height;
               MATRIX.tx = _loc4_.x - _loc13_.x * MATRIX.a;
               MATRIX.ty = _loc4_.y - _loc13_.y * MATRIX.d;
               _SafeStr_4914.draw(_loc6_,MATRIX,null,null,_loc4_,false);
            }
         }
         var _loc11_:Array = [_SafeStr_6398,_SafeStr_6215,_SafeStr_6169,_SafeStr_6368,_SafeStr_6298,_SafeStr_6448];
         for each(var _loc7_ in _children.iterator)
         {
            if(_loc7_.name != null && _loc7_.name.length > 0)
            {
               _loc8_ = _loc11_.indexOf(_loc7_.name);
               if(_loc8_ < 0)
               {
                  if(_loc7_.name == _SafeStr_6364)
                  {
                     _loc7_.x = _loc12_.x + contentPadding;
                     _loc7_.y = _loc12_.y + contentPadding;
                     _loc7_.visible = true;
                  }
                  else
                  {
                     _loc7_.visible = false;
                  }
               }
               else
               {
                  switch(_loc8_ % 3)
                  {
                     case 0:
                        _loc7_.x = Math.min(_SafeStr_6456,_SafeStr_4644.width - _loc7_.width);
                        break;
                     case 1:
                        _loc7_.x = Math.max(_SafeStr_4644.width - _loc7_.width,0) / 2;
                        break;
                     case 2:
                        _loc7_.x = Math.max(_SafeStr_4644.width - _loc7_.width - _SafeStr_6456,0);
                  }
                  if(_loc8_ < 3)
                  {
                     _loc7_.y = topPadding - _loc7_.height / 2;
                  }
                  else
                  {
                     _loc7_.y = _SafeStr_4644.height - (bottomPadding + _loc7_.height / 2);
                  }
                  _loc7_.visible = true;
                  _SafeStr_4914.fillRect(new Rectangle(_loc7_.x - _childMargin,_loc7_.y,_loc7_.width + _childMargin * 2,_loc7_.height),0);
               }
            }
            else
            {
               _loc7_.visible = false;
            }
         }
         _SafeStr_4914.unlock();
         _SafeStr_4644.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4644 = "_-G1K"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4914 = "_-81h"
 * @identifier _SafeStr_5338 = "_-H2J"
 * @identifier _SafeStr_6169 = "_-N2c"
 * @identifier _SafeStr_6215 = "_-I2J"
 * @identifier _SafeStr_6298 = "_-UX"
 * @identifier _SafeStr_6364 = "_-c1n"
 * @identifier _SafeStr_6368 = "_-E2c"
 * @identifier _SafeStr_6398 = "_-S2j"
 * @identifier _SafeStr_6427 = "_-nv"
 * @identifier _SafeStr_6448 = "_-T2Q"
 * @identifier _SafeStr_6456 = "_-m1l"
 * @identifier _SafeStr_7862 = "_-m1d"
 * @identifier _SafeStr_10087 = "_-jc"
 */
