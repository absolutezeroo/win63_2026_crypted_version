package com.sulake.habbo.freeflowchat.viewer.visualization.style
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.style._SafeCls_1775;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.StyleSheet;
   import flash.text.TextFormat;
   
   public class ChatStyle implements _SafeCls_1775, _SafeCls_1776
   {
      
      private var _background:BitmapData;
      
      private var _scale9Grid:Rectangle;
      
      private var _SafeStr_5164:BitmapData;
      
      private var _pointerY:int;
      
      private var _pointerXMargins:Array;
      
      private var _SafeStr_9810:Rectangle;
      
      private var _SafeStr_6579:TextFormat;
      
      private var _SafeStr_9462:BitmapData;
      
      private var _SafeStr_8496:Point;
      
      private var _SafeStr_8146:BitmapData;
      
      private var _SafeStr_7949:Point;
      
      private var _SafeStr_5528:BitmapData;
      
      private var _SafeStr_9476:Point;
      
      private var _SafeStr_9930:BitmapData;
      
      private var _color:BitmapData;
      
      private var _SafeStr_10287:Point;
      
      private var _overlap:Rectangle;
      
      private var _SafeStr_8892:Boolean;
      
      private var _SafeStr_9263:Boolean;
      
      private var _SafeStr_10155:Boolean;
      
      private var _SafeStr_9431:Boolean;
      
      private var _SafeStr_9338:Boolean;
      
      private var _isAnonymous:Boolean;
      
      private var _allowHTML:Boolean;
      
      private var _SafeStr_9816:StyleSheet;
      
      private var _SafeStr_8974:Boolean;
      
      private var _usePixelPerfectNineSlice:Boolean;
      
      public function ChatStyle(param1:BitmapData, param2:Rectangle, param3:BitmapData, param4:int, param5:Array, param6:Rectangle, param7:TextFormat, param8:Boolean, param9:BitmapData, param10:Point, param11:BitmapData, param12:Point, param13:Point, param14:BitmapData, param15:BitmapData, param16:Boolean, param17:Boolean, param18:Boolean, param19:Boolean, param20:Boolean, param21:Boolean, param22:BitmapData = null, param23:Point = null, param24:Rectangle = null, param25:Boolean = false, param26:StyleSheet = null, param27:Boolean = false)
      {
         super();
         _background = param1;
         _scale9Grid = param2;
         _SafeStr_5164 = param3;
         _pointerY = param4;
         _pointerXMargins = param5;
         _SafeStr_9810 = param6;
         _SafeStr_6579 = param7;
         _isAnonymous = param8;
         _SafeStr_9462 = param9;
         _SafeStr_8496 = param10;
         _SafeStr_8146 = param11;
         _SafeStr_7949 = param12;
         _SafeStr_9476 = param13;
         _SafeStr_5528 = param14;
         _SafeStr_9930 = param15;
         _SafeStr_8892 = param16;
         _SafeStr_9263 = param17;
         _SafeStr_10155 = param18;
         _SafeStr_9431 = param20;
         _SafeStr_9338 = param19;
         _color = param22;
         _SafeStr_10287 = param23;
         _overlap = param24;
         _allowHTML = param25;
         _SafeStr_9816 = param26;
         _SafeStr_8974 = param21;
         _usePixelPerfectNineSlice = param27;
      }
      
      public function getNewBackgroundSprite(param1:uint = 16777215) : Sprite
      {
         var _loc4_:BitmapData = null;
         var _loc2_:* = 0;
         var _loc5_:* = 0;
         var _loc3_:* = 0;
         if(_color != null)
         {
            _loc4_ = new BitmapData(_background.width,_background.height,_background.transparent,0);
            _loc4_.copyPixels(_background,_background.rect,new Point(0,0));
            _loc2_ = uint(param1 >> 16 & 0xFF);
            _loc5_ = uint(param1 >> 8 & 0xFF);
            _loc3_ = uint(param1 >> 0 & 0xFF);
            _loc4_.draw(_color,null,new ColorTransform(_loc2_ / 255,_loc5_ / 255,_loc3_ / 255),"darken");
         }
         else
         {
            _loc4_ = _background;
         }
         return _usePixelPerfectNineSlice ? HabboFreeFlowChat.createPixelPerfect9SliceSprite(_scale9Grid,_loc4_) : HabboFreeFlowChat.create9SliceSprite(_scale9Grid,_loc4_);
      }
      
      public function get textFormat() : TextFormat
      {
         return _SafeStr_6579;
      }
      
      public function get styleSheet() : StyleSheet
      {
         return _SafeStr_9816;
      }
      
      public function get pointer() : BitmapData
      {
         return _SafeStr_5164;
      }
      
      public function get pointerOffsetToBubbleBottom() : int
      {
         return _background.height - _pointerY;
      }
      
      public function getPointerLeftMargin(param1:int) : int
      {
         if(_pointerXMargins == null || _pointerXMargins.length < 1)
         {
            return param1;
         }
         return _pointerXMargins[0];
      }
      
      public function getPointerRightMargin(param1:int) : int
      {
         if(_pointerXMargins == null || _pointerXMargins.length < 2)
         {
            return param1;
         }
         return _pointerXMargins[1];
      }
      
      public function get isAnonymous() : Boolean
      {
         return _isAnonymous;
      }
      
      public function get faceOffset() : Point
      {
         return _SafeStr_9476;
      }
      
      public function getEmblem(param1:Boolean = false) : BitmapData
      {
         if(param1 && _SafeStr_8146 != null && _SafeStr_7949 != null)
         {
            return _SafeStr_8146;
         }
         return _SafeStr_8496 != null ? _SafeStr_9462 : null;
      }
      
      public function getEmblemOffset(param1:Boolean = false) : Point
      {
         if(param1 && _SafeStr_8146 != null && _SafeStr_7949 != null)
         {
            return _SafeStr_7949;
         }
         return _SafeStr_8496;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_5528;
      }
      
      public function get textFieldMargins() : Rectangle
      {
         return _SafeStr_9810;
      }
      
      public function get overlap() : Rectangle
      {
         return _overlap;
      }
      
      public function get selectorPreview() : BitmapData
      {
         return _SafeStr_9930;
      }
      
      public function get isSystemStyle() : Boolean
      {
         return _SafeStr_8892;
      }
      
      public function get purchasable() : Boolean
      {
         return _SafeStr_9263;
      }
      
      public function get isHcOnly() : Boolean
      {
         return _SafeStr_10155;
      }
      
      public function get isAmbassadorOnly() : Boolean
      {
         return _SafeStr_9431;
      }
      
      public function get isStaffOverrideable() : Boolean
      {
         return _SafeStr_9338;
      }
      
      public function get allowHTML() : Boolean
      {
         return _allowHTML;
      }
      
      public function get isNotification() : Boolean
      {
         return _SafeStr_8974;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1775 = "_-c16"
 * @identifier _SafeCls_1776 = "_-Ec"
 * @identifier _SafeStr_5164 = "_-31p"
 * @identifier _SafeStr_5528 = "_-a3"
 * @identifier _SafeStr_6579 = "_-P2f"
 * @identifier _SafeStr_7949 = "_-F2X"
 * @identifier _SafeStr_8146 = "_-62U"
 * @identifier _SafeStr_8496 = "_-71j"
 * @identifier _SafeStr_8892 = "_-s17"
 * @identifier _SafeStr_8974 = "_-Uc"
 * @identifier _SafeStr_9263 = "_-A21"
 * @identifier _SafeStr_9338 = "_-c1B"
 * @identifier _SafeStr_9431 = "_-72o"
 * @identifier _SafeStr_9462 = "_-N1d"
 * @identifier _SafeStr_9476 = "_-t1B"
 * @identifier _SafeStr_9810 = "_-Qc"
 * @identifier _SafeStr_9816 = "_-F24"
 * @identifier _SafeStr_9930 = "_-01R"
 * @identifier _SafeStr_10155 = "_-ua"
 * @identifier _SafeStr_10287 = "_-ij"
 */
