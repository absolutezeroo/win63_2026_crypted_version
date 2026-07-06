package com.sulake.habbo.freeflowchat.viewer.visualization
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.viewer.enum.ChatBubbleWidth;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style._SafeCls_1776;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class ChatBubble extends Sprite
   {
      
      public static const MAX_WIDTH_DEFAULT:uint = 300;
      
      public static const _SafeStr_11468:int = 15;
      
      private static const DESKTOP_MARGIN_LEFT:int = 85;
      
      private static const DESKTOP_MARGIN_RIGHT:int = 190;
      
      private static const LINEAR_INTERPOLATION_MS:uint = 150;
      
      private static const MAX_HEIGHT:uint = 108;
      
      private static const _SafeStr_10822:int = 28;
      
      private static const POINTER_DEFAULT_MARGIN_RIGHT:int = 15;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _SafeStr_4770:ChatItem;
      
      private var _background:Sprite;
      
      private var _SafeStr_5164:Bitmap;
      
      private var _SafeStr_5677:Bitmap;
      
      private var _SafeStr_4973:Bitmap;
      
      private var _SafeStr_4606:TextField;
      
      private var _style:_SafeCls_1776;
      
      private var _SafeStr_5426:uint = 0;
      
      private var _SafeStr_9299:uint;
      
      private var _SafeStr_6322:int;
      
      private var _SafeStr_6208:int;
      
      private var _SafeStr_8994:int;
      
      private var _SafeStr_9625:int;
      
      private var _SafeStr_9894:Number;
      
      private var _SafeStr_9341:Number;
      
      private var _SafeStr_7839:Boolean = false;
      
      private var _SafeStr_7515:int = 0;
      
      private var _SafeStr_7535:int;
      
      private var _SafeStr_9132:Boolean = false;
      
      private var _hasHitDesktopMargin:Boolean = false;
      
      private var _SafeStr_5240:Sprite;
      
      public function ChatBubble(param1:ChatItem, param2:_SafeCls_1776, param3:BitmapData, param4:String, param5:uint, param6:HabboFreeFlowChat, param7:int = -1, param8:Boolean = false, param9:int = -1)
      {
         var _loc26_:int = 0;
         var _loc29_:int = 0;
         var _loc30_:Array = null;
         var _loc15_:String = null;
         var _loc19_:String = null;
         var _loc20_:String = null;
         var _loc23_:int = 0;
         var _loc28_:BitmapData = null;
         super();
         _SafeStr_4617 = param6;
         _SafeStr_4770 = param1;
         _style = param2;
         _background = param2.getNewBackgroundSprite(param5);
         _SafeStr_5164 = param2.isAnonymous ? null : new Bitmap(param2.pointer);
         _SafeStr_9132 = param8;
         var _loc16_:int = 108 * param6.chatFontSizeScale;
         var _loc27_:int = 300;
         if(param7 != -1)
         {
            _loc27_ = ChatBubbleWidth.accordingToRoomChatSetting(param7);
         }
         else if(param6.roomChatSettings)
         {
            _loc27_ = ChatBubbleWidth.accordingToRoomChatSetting(param6.roomChatSettings.bubbleWidth);
         }
         _loc27_ -= 15;
         this.cacheAsBitmap = true;
         var _loc12_:int = _loc27_ - param2.textFieldMargins.x - param2.textFieldMargins.width;
         _SafeStr_4606 = new TextField();
         _SafeStr_4606.width = _loc12_;
         _SafeStr_4606.multiline = true;
         _SafeStr_4606.wordWrap = true;
         _SafeStr_4606.selectable = false;
         _SafeStr_4606.thickness = -15;
         _SafeStr_4606.sharpness = 80;
         _SafeStr_4606.antiAliasType = "advanced";
         _SafeStr_4606.embedFonts = true;
         _SafeStr_4606.gridFitType = "pixel";
         _SafeStr_4606.cacheAsBitmap = true;
         var _loc24_:TextFormat = createScaledTextFormat(param2.textFormat,param6.chatFontSizeScale);
         _SafeStr_4606.defaultTextFormat = _loc24_;
         _SafeStr_4606.styleSheet = _style.styleSheet;
         _SafeStr_4606.addEventListener("link",onTextLinkEvent);
         var _loc11_:Boolean = param1.chatType == 0;
         var _loc21_:Boolean = param1.chatType == 2;
         var _loc14_:Boolean = !_loc11_ && !_loc21_ && !_style.isAnonymous;
         if(_loc14_)
         {
            _SafeStr_4606.alpha = 0.6;
         }
         var _loc18_:String = (_loc14_ ? "<i>" : "") + (_style.isAnonymous ? "" : "<b>" + param4 + ": </b>");
         _loc18_ = _loc18_ + (_loc21_ ? "<b>" : "") + param1.text + (_loc21_ ? "</b>" : "");
         _loc18_ = _loc18_ + (_loc14_ ? "</i>" : "");
         if(param1.links == null || param1.links[0] == null)
         {
            _SafeStr_4606.htmlText = _loc18_;
         }
         else
         {
            _loc29_ = -1;
            _loc30_ = [];
            _loc26_ = 0;
            while(_loc26_ < param1.links.length)
            {
               _loc15_ = param1.links[_loc26_][0][1];
               _loc19_ = "<a href=\"" + _loc15_ + "\">" + _loc15_ + "</a>";
               _loc20_ = "{" + _loc26_ + "}";
               _loc23_ = param1.text.indexOf(_loc20_);
               _loc29_ = _loc23_ + _loc19_.length;
               _loc30_.push([_loc23_,_loc29_]);
               _loc18_ = _loc18_.replace(_loc20_,_loc19_);
               _loc26_++;
            }
            _SafeStr_4606.htmlText = _loc18_;
         }
         var _loc17_:int = Math.min(_loc27_,_SafeStr_4606.textWidth + param2.textFieldMargins.x + param2.textFieldMargins.width);
         var _loc10_:int = _SafeStr_4606.textHeight + param2.textFieldMargins.y + param2.textFieldMargins.height;
         var _loc25_:Boolean = _SafeStr_4606.numLines > 1;
         if(!_style.isSystemStyle)
         {
            _loc10_ = Math.min(_loc16_,_loc10_);
         }
         if(param9 != -1)
         {
            _loc10_ = Math.max(param9,_loc10_);
         }
         _loc17_ = Math.max(_loc17_,_background.width);
         _loc10_ = Math.max(_loc10_,_background.height);
         _background.width = _loc17_;
         _background.height = _loc10_;
         _background.x = 0;
         _background.y = 0;
         _background.cacheAsBitmap = true;
         addChild(_background);
         var _loc13_:BitmapData = param2.getEmblem(_loc25_);
         var _loc22_:Point = param2.getEmblemOffset(_loc25_);
         if(_loc13_ != null && _loc22_ != null)
         {
            _SafeStr_5677 = new Bitmap(_loc13_);
            _SafeStr_5677.x = _loc22_.x;
            _SafeStr_5677.y = _loc22_.y;
            addChild(_SafeStr_5677);
         }
         if(!_style.isAnonymous)
         {
            _SafeStr_5164.x = Math.max(param2.getPointerLeftMargin(28),Math.min(param2.getPointerRightMargin(15),userRelativePosX));
            _SafeStr_5164.y = _loc10_ - param2.pointerOffsetToBubbleBottom;
            addChild(_SafeStr_5164);
         }
         if(param3 != null && param2.faceOffset != null)
         {
            if(param3.height > _loc10_)
            {
               _loc28_ = new BitmapData(param3.width,_loc10_);
               _loc28_.copyPixels(param3,new Rectangle(0,param3.height - _loc10_,param3.width,_loc10_),new Point(0,0));
            }
            else
            {
               _loc28_ = param3;
            }
            _SafeStr_4973 = new Bitmap(_loc28_);
            _SafeStr_4973.x = param2.faceOffset.x - _loc28_.width / 2;
            _SafeStr_4973.y = Math.max(1,param2.faceOffset.y - _loc28_.height / 2);
            addChild(_SafeStr_4973);
         }
         _SafeStr_4606.width = Math.min(_loc12_,_SafeStr_4606.textWidth + _style.textFieldMargins.width);
         _SafeStr_4606.height = _SafeStr_4606.textHeight + _style.textFieldMargins.height;
         _SafeStr_4606.x = param2.textFieldMargins.x;
         _SafeStr_4606.y = param2.textFieldMargins.y;
         addChild(_SafeStr_4606);
         if(_style.isNotification && _SafeStr_4973 != null)
         {
            _SafeStr_4973.y = Math.max(1,height / 2 - _loc28_.height / 2);
         }
         if(!_style.isSystemStyle && _SafeStr_4606.textHeight > _loc16_)
         {
            _SafeStr_5240 = new Sprite();
            _SafeStr_5240.graphics.clear();
            _SafeStr_5240.graphics.beginFill(16777215);
            _SafeStr_5240.graphics.drawRect(0,0,_SafeStr_4606.textWidth + 5,_loc16_ - param2.textFieldMargins.height);
            _SafeStr_4606.mask = _SafeStr_5240;
            addChild(_SafeStr_5240);
         }
         this.addEventListener("addedToStage",onAddedToStage);
      }
      
      public function dispose() : void
      {
         this.removeEventListener("addedToStage",onAddedToStage);
         this.removeEventListener("click",onMouseClick);
         if(_SafeStr_5240)
         {
            removeChild(_SafeStr_5240);
         }
         if(_SafeStr_4606)
         {
            _SafeStr_4606.removeEventListener("link",onTextLinkEvent);
         }
         removeChild(_SafeStr_4606);
         if(_SafeStr_4973 != null && _style.faceOffset != null)
         {
            removeChild(_SafeStr_4973);
         }
         if(_SafeStr_5677 != null && _SafeStr_5677.parent != null)
         {
            removeChild(_SafeStr_5677);
         }
         if(_SafeStr_5164 && _SafeStr_5164.parent)
         {
            removeChild(_SafeStr_5164);
         }
         removeChild(_background);
         _SafeStr_5240 = null;
         _SafeStr_4606 = null;
         _SafeStr_5677 = null;
         _SafeStr_4973 = null;
         _SafeStr_5164 = null;
         _background = null;
         _style = null;
      }
      
      private function onTextLinkEvent(param1:TextEvent) : void
      {
         if(param1.text && param1.text.length > 0)
         {
            _SafeStr_4617.context.createLinkEvent(param1.text);
         }
      }
      
      public function get displayedHeight() : Number
      {
         return _style.isSystemStyle ? height : Math.min(int(108 * _SafeStr_4617.chatFontSizeScale),height);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         this.addEventListener("click",onMouseClick);
      }
      
      public function moveTo(param1:int, param2:int) : void
      {
         if(_SafeStr_6322 != param1 || _SafeStr_6208 != param2)
         {
            _SafeStr_9299 = _SafeStr_5426;
            _SafeStr_8994 = proxyX;
            _SafeStr_9625 = y;
            _SafeStr_6322 = param1;
            _SafeStr_6208 = param2;
            _SafeStr_9894 = (param1 - proxyX) / 150;
            _SafeStr_9341 = (param2 - y) / 150;
         }
      }
      
      public function warpTo(param1:int, param2:int) : void
      {
         _SafeStr_6322 = param1;
         _SafeStr_6208 = param2;
         proxyX = param1;
         y = param2;
         repositionPointer();
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:* = 0;
         _SafeStr_5426 += param1;
         if(proxyX != _SafeStr_6322 || y != _SafeStr_6208)
         {
            _loc2_ = uint(_SafeStr_5426 - _SafeStr_9299);
            if(_loc2_ < 150)
            {
               proxyX = _SafeStr_8994 + _loc2_ * _SafeStr_9894;
               y = int(_SafeStr_9625 + _loc2_ * _SafeStr_9341);
            }
            else
            {
               proxyX = _SafeStr_6322;
               y = _SafeStr_6208;
            }
         }
         repositionPointer();
      }
      
      public function get proxyX() : int
      {
         return _SafeStr_7535;
      }
      
      public function set proxyX(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_7535 = param1;
         if(_SafeStr_9132 && stage)
         {
            _loc2_ = _SafeStr_7535 + _SafeStr_7515;
            _hasHitDesktopMargin = false;
            _loc3_ = stage.stageWidth - 190 - width;
            if(_loc2_ > _loc3_)
            {
               _loc2_ = _loc3_;
               _hasHitDesktopMargin = true;
            }
            if(_loc2_ < 85)
            {
               _loc2_ = 85;
               _hasHitDesktopMargin = true;
            }
            x = _loc2_;
         }
         else
         {
            x = _SafeStr_7535 + _SafeStr_7515;
         }
      }
      
      public function repositionPointer() : void
      {
         if(_SafeStr_5164 && _SafeStr_5164.parent)
         {
            _SafeStr_5164.x = Math.max(_style.getPointerLeftMargin(28),Math.min(_background.width - _style.getPointerRightMargin(15),userRelativePosX));
            _SafeStr_5164.y = _background.height - _style.pointerOffsetToBubbleBottom;
         }
      }
      
      public function get readyToRecycle() : Boolean
      {
         return _SafeStr_7839;
      }
      
      public function set readyToRecycle(param1:Boolean) : void
      {
         _SafeStr_7839 = param1;
         if(param1)
         {
            this.removeEventListener("click",onMouseClick);
         }
      }
      
      public function get timeStamp() : uint
      {
         return _SafeStr_4770.timeStamp;
      }
      
      public function set component(param1:HabboFreeFlowChat) : void
      {
         _SafeStr_4617 = param1;
      }
      
      private function get userRelativePosX() : int
      {
         return userScreenPos.x - this.x;
      }
      
      public function get userScreenPos() : Point
      {
         if(_SafeStr_4770.forcedScreenLocation)
         {
            if(_SafeStr_4617.displayObject.stage == null)
            {
               return ZERO_POINT;
            }
            return new Point(_SafeStr_4617.displayObject.stage.stageWidth / 2 + Number(_SafeStr_4770.forcedScreenLocation),500);
         }
         return _SafeStr_4617.getScreenPointFromRoomLocation(_SafeStr_4770.roomId,_SafeStr_4770.userLocation);
      }
      
      public function get roomId() : int
      {
         return _SafeStr_4770.roomId;
      }
      
      public function set roomPanOffsetX(param1:int) : void
      {
         if(_SafeStr_7515 != param1)
         {
            _SafeStr_7515 = param1;
            warpTo(_SafeStr_6322,_SafeStr_6208);
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(_style && _style.isAnonymous)
         {
            return;
         }
         if(!_SafeStr_4617.clickHasToPropagate(param1))
         {
            _SafeStr_4617.selectAvatarWithChatItem(_SafeStr_4770);
            param1.stopImmediatePropagation();
         }
      }
      
      public function get overlap() : Rectangle
      {
         return _style.overlap;
      }
      
      public function get hasHitDesktopMargin() : Boolean
      {
         return _hasHitDesktopMargin;
      }
      
      public function drawToBitmap(param1:BitmapData) : void
      {
         param1.draw(this);
      }
      
      private function createScaledTextFormat(param1:TextFormat, param2:Number) : TextFormat
      {
         var _loc4_:TextFormat = new TextFormat();
         if(param1 != null)
         {
            _loc4_.font = param1.font;
            _loc4_.size = param1.size;
            _loc4_.color = param1.color;
            _loc4_.bold = param1.bold;
            _loc4_.italic = param1.italic;
            _loc4_.underline = param1.underline;
            _loc4_.url = param1.url;
            _loc4_.target = param1.target;
            _loc4_.align = param1.align;
            _loc4_.leftMargin = param1.leftMargin;
            _loc4_.rightMargin = param1.rightMargin;
            _loc4_.indent = param1.indent;
            _loc4_.leading = param1.leading;
            _loc4_.blockIndent = param1.blockIndent;
            _loc4_.bullet = param1.bullet;
            _loc4_.kerning = param1.kerning;
            _loc4_.letterSpacing = param1.letterSpacing;
            _loc4_.tabStops = param1.tabStops;
         }
         var _loc3_:Number = _loc4_.size == null ? 12 : Number(_loc4_.size);
         _loc4_.size = Math.max(1,_loc3_ * param2);
         return _loc4_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1776 = "_-Ec"
 * @identifier _SafeStr_4606 = "_-7k"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4770 = "_-H1f"
 * @identifier _SafeStr_4973 = "_-01Y"
 * @identifier _SafeStr_5164 = "_-31p"
 * @identifier _SafeStr_5240 = "_-G2h"
 * @identifier _SafeStr_5426 = "_-YV"
 * @identifier _SafeStr_5677 = "_-L1I"
 * @identifier _SafeStr_6208 = "_-FP"
 * @identifier _SafeStr_6322 = "_-U1u"
 * @identifier _SafeStr_7515 = "_-92p"
 * @identifier _SafeStr_7535 = "_-D1w"
 * @identifier _SafeStr_7839 = "_-LY"
 * @identifier _SafeStr_8994 = "_-Z1F"
 * @identifier _SafeStr_9132 = "_-71H"
 * @identifier _SafeStr_9299 = "_-EB"
 * @identifier _SafeStr_9341 = "_-VO"
 * @identifier _SafeStr_9625 = "_-82c"
 * @identifier _SafeStr_9894 = "_-O1P"
 * @identifier _SafeStr_10822 = "_-P1l"
 * @identifier _SafeStr_11468 = "_-G27"
 */
