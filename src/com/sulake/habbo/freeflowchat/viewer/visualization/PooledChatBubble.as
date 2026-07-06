package com.sulake.habbo.freeflowchat.viewer.visualization
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.viewer.enum.ChatBubbleWidth;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style._SafeCls_1776;
   import com.sulake.room.object.IRoomObject;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class PooledChatBubble extends Sprite
   {
      
      public static const MAX_WIDTH_DEFAULT:uint = 300;
      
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
      
      private var _SafeStr_5938:BitmapData;
      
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
      
      private var _SafeStr_5101:int = -1;
      
      public function PooledChatBubble(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_5164 = new Bitmap();
         _SafeStr_5677 = new Bitmap();
         _SafeStr_4973 = new Bitmap();
         _SafeStr_4606 = new TextField();
         _SafeStr_5240 = new Sprite();
         this.addEventListener("addedToStage",onAddedToStage);
         this.addEventListener("removedFromStage",onRemovedFromStage);
      }
      
      public function set chatItem(param1:ChatItem) : void
      {
         _SafeStr_4770 = param1;
      }
      
      public function set face(param1:BitmapData) : void
      {
         _SafeStr_5938 = param1;
      }
      
      public function set style(param1:_SafeCls_1776) : void
      {
         _style = param1;
      }
      
      public function recreate(param1:String, param2:uint, param3:Boolean = false, param4:int = -1) : void
      {
         var _loc21_:int = 0;
         var _loc24_:int = 0;
         var _loc25_:Array = null;
         var _loc10_:String = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc18_:int = 0;
         var _loc23_:BitmapData = null;
         _background = _style.getNewBackgroundSprite(param2);
         _SafeStr_5164.bitmapData = _style.pointer;
         _SafeStr_9132 = param3;
         var _loc11_:int = 108 * _SafeStr_4617.chatFontSizeScale;
         var _loc7_:int = (int(_SafeStr_4617.roomChatSettings ? ChatBubbleWidth.accordingToRoomChatSetting(_SafeStr_4617.roomChatSettings.bubbleWidth) : 300)) - _style.textFieldMargins.x - _style.textFieldMargins.width;
         _SafeStr_4606.width = _loc7_;
         _SafeStr_4606.multiline = true;
         _SafeStr_4606.wordWrap = true;
         _SafeStr_4606.selectable = false;
         _SafeStr_4606.thickness = -15;
         _SafeStr_4606.sharpness = 80;
         _SafeStr_4606.antiAliasType = "advanced";
         _SafeStr_4606.embedFonts = true;
         _SafeStr_4606.gridFitType = "pixel";
         _SafeStr_4606.cacheAsBitmap = !_style.allowHTML;
         _SafeStr_4606.styleSheet = null;
         var _loc19_:TextFormat = createScaledTextFormat(_style.textFormat,_SafeStr_4617.chatFontSizeScale);
         _SafeStr_4606.defaultTextFormat = _loc19_;
         _SafeStr_4606.styleSheet = _style.styleSheet;
         _SafeStr_4606.addEventListener("link",onTextLinkEvent);
         var _loc6_:Boolean = _SafeStr_4770.chatType == 0;
         var _loc16_:Boolean = _SafeStr_4770.chatType == 2;
         var _loc9_:Boolean = !_loc6_ && !_loc16_ && !_style.isAnonymous;
         if(_loc9_)
         {
            _SafeStr_4606.alpha = 0.6;
         }
         else
         {
            _SafeStr_4606.alpha = 1;
         }
         var _loc13_:String = (_loc9_ ? "<i>" : "") + (_style.isAnonymous ? "" : "<b>" + param1 + ": </b>");
         _loc13_ = _loc13_ + (_loc16_ ? "<b>" : "") + _SafeStr_4770.text + (_loc16_ ? "</b>" : "");
         _loc13_ = _loc13_ + (_loc9_ ? "</i>" : "");
         if(_SafeStr_4770.links == null || _SafeStr_4770.links[0] == null)
         {
            _SafeStr_4606.htmlText = _loc13_;
         }
         else
         {
            _loc24_ = -1;
            _loc25_ = [];
            _loc21_ = 0;
            while(_loc21_ < _SafeStr_4770.links.length)
            {
               _loc10_ = _SafeStr_4770.links[_loc21_][0][1];
               _loc14_ = "<a href=\"" + _loc10_ + "\">" + _loc10_ + "</a>";
               _loc15_ = "{" + _loc21_ + "}";
               _loc18_ = _SafeStr_4770.text.indexOf(_loc15_);
               _loc24_ = _loc18_ + _loc14_.length;
               _loc25_.push([_loc18_,_loc24_]);
               _loc13_ = _loc13_.replace(_loc15_,_loc14_);
               _loc21_++;
            }
            _SafeStr_4606.htmlText = _loc13_;
         }
         _SafeStr_5101 = param4;
         var _loc12_:int = Math.min(300,_SafeStr_4606.textWidth + _style.textFieldMargins.x + _style.textFieldMargins.width);
         var _loc5_:int = _SafeStr_4606.textHeight + _style.textFieldMargins.y + _style.textFieldMargins.height;
         var _loc20_:Boolean = _SafeStr_4606.numLines > 1;
         if(!_style.isSystemStyle)
         {
            _loc5_ = Math.min(_loc11_,_loc5_);
         }
         if(param4 != -1)
         {
            _loc5_ = Math.max(param4,_loc5_);
         }
         _loc12_ = Math.max(_loc12_,_background.width);
         _loc5_ = Math.max(_loc5_,_background.height);
         _background.width = _loc12_;
         _background.height = _loc5_;
         _background.x = 0;
         _background.y = 0;
         _background.cacheAsBitmap = true;
         addChild(_background);
         var _loc8_:BitmapData = _style.getEmblem(_loc20_);
         var _loc17_:Point = _style.getEmblemOffset(_loc20_);
         if(_loc8_ != null && _loc17_ != null)
         {
            _SafeStr_5677.bitmapData = _loc8_;
            _SafeStr_5677.x = _loc17_.x;
            _SafeStr_5677.y = _loc17_.y;
            addChild(_SafeStr_5677);
         }
         else
         {
            _SafeStr_5677.bitmapData = null;
         }
         if(!_style.isAnonymous)
         {
            _SafeStr_5164.x = Math.max(_style.getPointerLeftMargin(28),Math.min(_background.width - _style.getPointerRightMargin(15),currentUserRelativePosX));
            _SafeStr_5164.y = _loc5_ - _style.pointerOffsetToBubbleBottom;
            addChild(_SafeStr_5164);
         }
         if(_SafeStr_5938 != null && _style.faceOffset != null)
         {
            if(_SafeStr_5938.height > _loc5_)
            {
               _loc23_ = new BitmapData(_SafeStr_5938.width,_loc5_);
               _loc23_.copyPixels(_SafeStr_5938,new Rectangle(0,_SafeStr_5938.height - _loc5_,_SafeStr_5938.width,_loc5_),new Point(0,0));
            }
            else
            {
               _loc23_ = _SafeStr_5938;
            }
            _SafeStr_4973.bitmapData = _loc23_;
            _SafeStr_4973.x = _style.faceOffset.x - _loc23_.width / 2;
            _SafeStr_4973.y = Math.max(1,_style.faceOffset.y - _loc23_.height / 2);
            addChild(_SafeStr_4973);
         }
         _SafeStr_4606.width = Math.min(_loc7_,_SafeStr_4606.textWidth + _style.textFieldMargins.width);
         _SafeStr_4606.height = _SafeStr_4606.textHeight + _style.textFieldMargins.height;
         _SafeStr_4606.x = _style.textFieldMargins.x;
         _SafeStr_4606.y = _style.textFieldMargins.y;
         addChild(_SafeStr_4606);
         if(!_style.isSystemStyle && _SafeStr_4606.textHeight > _loc11_)
         {
            _SafeStr_5240.graphics.clear();
            _SafeStr_5240.graphics.beginFill(16777215);
            _SafeStr_5240.graphics.drawRect(0,0,_SafeStr_4606.textWidth + 5,_loc11_ - _style.textFieldMargins.height);
            _SafeStr_5240.graphics.endFill();
            _SafeStr_4606.mask = _SafeStr_5240;
            addChild(_SafeStr_5240);
            _SafeStr_5240.x = _SafeStr_4606.x;
            _SafeStr_5240.y = _SafeStr_4606.y;
         }
         else
         {
            _SafeStr_5240.graphics.clear();
            _SafeStr_4606.mask = null;
         }
         if(_style.isNotification && _SafeStr_4973 != null && _SafeStr_4973.bitmapData != null)
         {
            _SafeStr_4973.y = Math.max(1,height / 2 - _SafeStr_4973.bitmapData.height / 2);
            _SafeStr_4973.x -= 0.5;
            if(!_style.isAnonymous)
            {
               _SafeStr_4973.y -= _SafeStr_5164.height / 2 - 1;
            }
         }
         this.cacheAsBitmap = !_style.allowHTML;
         _SafeStr_7839 = false;
         _SafeStr_5426 = 0;
         visible = false;
      }
      
      public function unregister() : void
      {
         this.cacheAsBitmap = false;
         this.removeEventListener("click",onMouseClick);
         if(_SafeStr_5240.parent == this)
         {
            safelyRemoveChild(_SafeStr_5240);
         }
         safelyRemoveChild(_SafeStr_4606);
         if(_style.faceOffset != null && _SafeStr_4973.parent == this)
         {
            safelyRemoveChild(_SafeStr_4973);
            _SafeStr_4973.bitmapData = null;
         }
         if(_SafeStr_5677.parent == this)
         {
            safelyRemoveChild(_SafeStr_5677);
            _SafeStr_5677.bitmapData = null;
         }
         if(_SafeStr_5164 && _SafeStr_5164.parent)
         {
            safelyRemoveChild(_SafeStr_5164);
         }
         safelyRemoveChild(_background);
         if(_SafeStr_4606)
         {
            _SafeStr_4606.removeEventListener("link",onTextLinkEvent);
         }
      }
      
      private function onTextLinkEvent(param1:TextEvent) : void
      {
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc3_:TextField = null;
         var _loc2_:Point = null;
         var _loc5_:Rectangle = null;
         var _loc6_:String = null;
         if(param1.text && param1.text.length > 0)
         {
            _loc7_ = param1.text;
            _loc4_ = "highlight/";
            if(_loc7_.indexOf(_loc4_) > -1)
            {
               _loc3_ = param1.target as TextField;
               _loc2_ = new Point(_loc3_.mouseX,_loc3_.mouseY);
               _loc2_ = _loc3_.localToGlobal(_loc2_);
               _loc5_ = new Rectangle(_loc2_.x,_loc2_.y);
               _loc6_ = _loc7_.substr(_loc7_.indexOf(_loc4_) + _loc4_.length,_loc7_.length);
               _SafeStr_4617.windowManager.hideHint();
               _SafeStr_4617.windowManager.showHint(_loc6_.toLocaleUpperCase(),_loc5_);
            }
            else
            {
               _SafeStr_4617.context.createLinkEvent(param1.text);
            }
         }
      }
      
      private function safelyRemoveChild(param1:DisplayObject) : void
      {
         try
         {
            removeChild(param1);
         }
         catch(error:ArgumentError)
         {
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
      
      private function onRemovedFromStage(param1:Event) : void
      {
         this.removeEventListener("click",onMouseClick);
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
            if(_loc2_ < 150 && _loc2_ > 0)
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
         if(_SafeStr_5426 > 150 && !visible)
         {
            visible = true;
         }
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
            _SafeStr_5164.x = Math.max(_style.getPointerLeftMargin(28),Math.min(_background.width - _style.getPointerRightMargin(15),currentUserRelativePosX));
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
      
      private function get currentUserRelativePosX() : int
      {
         return currentUserScreenPos.x - this.x;
      }
      
      public function get scrolledUserPositionX() : int
      {
         var _loc1_:Point = _SafeStr_4617.roomEngine.getRoomCanvasScreenOffset(_SafeStr_4770.roomId);
         return userScreenPos.x - (_loc1_ != null ? _loc1_.x : 0);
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
      
      private function get currentUserScreenPos() : Point
      {
         if(_SafeStr_4770.forcedScreenLocation)
         {
            return userScreenPos;
         }
         if(_SafeStr_4617 == null || _SafeStr_4617.roomEngine == null)
         {
            return userScreenPos;
         }
         var _loc1_:IRoomObject = _SafeStr_4617.roomEngine.getRoomObject(_SafeStr_4770.roomId,_SafeStr_4770.userId,100);
         if(_loc1_ != null)
         {
            return _SafeStr_4617.getScreenPointFromRoomLocation(_SafeStr_4770.roomId,_loc1_.getLocation());
         }
         return userScreenPos;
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
      
      public function get roomPanOffsetX() : int
      {
         return _SafeStr_7515;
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
      
      public function get minHeight() : int
      {
         return _SafeStr_5101;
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
 * @identifier _SafeStr_5101 = "_-vx"
 * @identifier _SafeStr_5164 = "_-31p"
 * @identifier _SafeStr_5240 = "_-G2h"
 * @identifier _SafeStr_5426 = "_-YV"
 * @identifier _SafeStr_5677 = "_-L1I"
 * @identifier _SafeStr_5938 = "_-72J"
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
 */
