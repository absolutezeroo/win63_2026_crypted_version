package com.sulake.habbo.freeflowchat.history.visualization
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.SmoothScroller;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.history.ChatHistoryBuffer;
   import com.sulake.habbo.freeflowchat.history.visualization.entry._SafeCls_2418;
   import com.sulake.habbo.freeflowchat.history.visualization.entry._SafeCls_2999;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class ChatHistoryScrollView implements _SafeCls_47
   {
      
      private static const SPRINGBACK_DURATION_MS:int = 180;
      
      private static const AUTO_SCROLL_TO_LATEST_DURATION_MS:int = 140;
      
      private static const _SafeStr_10801:int = 200;
      
      private static const _SafeStr_11400:int = 200;
      
      private static const MOST_RECENT_HISTORY_BOTTOM_PADDING_THRESHOLD:int = 100;
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _historyBuffer:ChatHistoryBuffer;
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_5066:Stage;
      
      private var _SafeStr_4822:Vector.<_SafeCls_2999>;
      
      private var _SafeStr_4864:int = 0;
      
      private var _SafeStr_4789:Rectangle;
      
      private var _visibleWidth:int = 0;
      
      private var _SafeStr_8511:int;
      
      private var _SafeStr_9626:int;
      
      private var _SafeStr_5240:Sprite;
      
      private var _SafeStr_5775:Sprite;
      
      private var _SafeStr_5514:Boolean = false;
      
      private var _scrollBar:ChatHistoryScrollBar;
      
      private var _ignore:Bitmap;
      
      private var _SafeStr_4771:_SafeCls_2999;
      
      private var _SafeStr_10363:Number = 200;
      
      private var _SafeStr_5344:SmoothScroller;
      
      private var _SafeStr_6186:Boolean = false;
      
      private var _SafeStr_8208:Boolean = false;
      
      private var _SafeStr_7255:Number = 0;
      
      private var _SafeStr_7112:int = 0;
      
      private var _SafeStr_6430:int = 0;
      
      private var _SafeStr_8173:Boolean = false;
      
      private var _SafeStr_7455:Number = 0;
      
      private var _SafeStr_7297:int = 0;
      
      private var _SafeStr_6347:int = 0;
      
      private var _SafeStr_5645:Boolean = false;
      
      private var _SafeStr_6622:int = 300;
      
      public function ChatHistoryScrollView(param1:HabboFreeFlowChat, param2:ChatHistoryBuffer)
      {
         super();
         _SafeStr_4617 = param1;
         _historyBuffer = param2;
         _rootDisplayObject = new Sprite();
         _rootDisplayObject.x = 0;
         _rootDisplayObject.y = 0;
         _SafeStr_5775 = new Sprite();
         _rootDisplayObject.addChild(_SafeStr_5775);
         _rootDisplayObject.addEventListener("addedToStage",onAddedToStage);
         _scrollBar = new ChatHistoryScrollBar(this,param1);
         _ignore = new Bitmap();
         _ignore.bitmapData = BitmapData(_SafeStr_4617.assets.getAssetByName("close_x").content);
         _SafeStr_4771 = null;
         _SafeStr_5344 = new SmoothScroller(getScrollTopY,setSmoothScrollTopY,getWheelScrollAxisSize,_SafeStr_10363,60,false,onWheelScrollCompleted,NaN,false);
      }
      
      public function dispose() : void
      {
         deactivateScrolling();
         deactivateView();
         stopScrollWheel();
         _SafeStr_5240 = null;
         _ignore = null;
         _SafeStr_4771 = null;
         if(_SafeStr_5344)
         {
            _SafeStr_5344.dispose();
            _SafeStr_5344 = null;
         }
         if(_rootDisplayObject)
         {
            _rootDisplayObject.removeEventListener("addedToStage",onAddedToStage);
            _rootDisplayObject = null;
         }
         _SafeStr_5775 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5240 == null && _rootDisplayObject == null;
      }
      
      public function get rootDisplayObject() : DisplayObjectContainer
      {
         return _rootDisplayObject;
      }
      
      public function activateView() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_2999 = null;
         var _loc1_:_SafeCls_2418 = null;
         if(!_historyBuffer)
         {
            return;
         }
         deactivateView();
         _SafeStr_4822 = new Vector.<_SafeCls_2999>(_historyBuffer.entries.length);
         _loc4_ = 0;
         _loc3_ = -_SafeStr_4864;
         while(_loc4_ < _historyBuffer.entries.length)
         {
            _loc2_ = new _SafeCls_2999();
            _loc1_ = _historyBuffer.entries[_loc4_];
            _loc2_.roomId = _loc1_.roomId;
            _loc2_.userIndex = _loc1_.userIndex;
            _loc2_.webId = _loc1_.webId;
            _loc2_.bitmapData = _loc1_.bitmap;
            _loc2_.canIgnore = _loc1_.canIgnore;
            _loc2_.userName = _loc1_.userName;
            _loc3_ -= _loc1_.overlap.y;
            _loc2_.y = _loc3_;
            _loc2_.x = 3;
            _loc3_ += _loc2_.bitmapData.height;
            _loc3_ -= 8;
            _SafeStr_4822[_loc4_] = _loc2_;
            _rootDisplayObject.addChild(_SafeStr_4822[_loc4_]);
            _loc4_++;
         }
         _rootDisplayObject.addChild(_scrollBar.displayObject);
         _SafeStr_5514 = true;
         _scrollBar.updateThumbTrack();
      }
      
      public function deactivateView() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_4822 != null)
         {
            for each(var _loc1_ in _SafeStr_4822)
            {
               _rootDisplayObject.removeChild(_loc1_);
               _loc1_.bitmapData = null;
            }
         }
         if(_SafeStr_4771 != null)
         {
            _rootDisplayObject.removeChild(_ignore);
            _SafeStr_4771 = null;
         }
         _SafeStr_4822 = new Vector.<_SafeCls_2999>(0);
         if(_scrollBar.displayObject != null && _scrollBar.displayObject.parent == _rootDisplayObject)
         {
            _rootDisplayObject.removeChild(_scrollBar.displayObject);
         }
         _SafeStr_5514 = false;
      }
      
      public function activateScrolling() : void
      {
         deactivateScrolling();
         _rootDisplayObject.addEventListener("mouseDown",mouseDragEventHandler);
         _rootDisplayObject.addEventListener("mouseWheel",mouseWheelEventHandler);
         _SafeStr_5066 = _rootDisplayObject.stage;
         if(_SafeStr_5066 != null)
         {
            _SafeStr_5066.addEventListener("resize",onStageResized);
         }
      }
      
      public function deactivateScrolling() : void
      {
         if(_rootDisplayObject)
         {
            _rootDisplayObject.removeEventListener("mouseDown",mouseDragEventHandler);
            _rootDisplayObject.removeEventListener("mouseWheel",mouseWheelEventHandler);
         }
         if(_SafeStr_5066)
         {
            _SafeStr_5066.removeEventListener("mouseMove",mouseDragEventHandler,true);
            _SafeStr_5066.removeEventListener("mouseUp",mouseDragEventHandler);
            _SafeStr_5066.removeEventListener("resize",onStageResized);
         }
         _SafeStr_6186 = false;
         stopScrollWheel();
      }
      
      public function get topY() : int
      {
         return _SafeStr_4864;
      }
      
      public function get bufferHeight() : int
      {
         return _historyBuffer.totalHeight;
      }
      
      public function set topY(param1:int) : void
      {
         setTopY(param1,false);
      }
      
      private function setTopY(param1:int, param2:Boolean) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_2418 = null;
         var _loc4_:Number = param1 - _SafeStr_4864;
         _SafeStr_4864 = param1;
         if(_SafeStr_4822)
         {
            _loc6_ = 0;
            _loc5_ = -_SafeStr_4864;
            while(_loc6_ < _historyBuffer.entries.length)
            {
               if(_SafeStr_4822.length <= _loc6_)
               {
                  break;
               }
               _loc3_ = _historyBuffer.entries[_loc6_];
               _loc5_ -= _loc3_.overlap.y;
               _SafeStr_4822[_loc6_].y = _loc5_;
               _loc5_ += _loc3_.bitmap.height - 8;
               _loc6_++;
            }
         }
         if(_SafeStr_4771 != null)
         {
            _ignore.y = _SafeStr_4771.y + (_SafeStr_4771.height - _ignore.height) / 2;
         }
         _scrollBar.updateThumbTrack();
         if(!param2 && _SafeStr_5344 != null && _SafeStr_5344.isScrolling)
         {
            _SafeStr_5344.adjustStartPosition(_loc4_);
         }
      }
      
      public function addHistoryEntry(param1:_SafeCls_2418) : void
      {
         var _loc3_:Boolean = _SafeStr_5645;
         var _loc2_:_SafeCls_2999 = new _SafeCls_2999();
         _loc2_.bitmapData = param1.bitmap;
         _loc2_.y = -_SafeStr_4864 + _historyBuffer.totalHeight - param1.bitmap.height + 8;
         _loc2_.x = 3;
         _loc2_.userIndex = param1.userIndex;
         _loc2_.webId = param1.webId;
         _loc2_.roomId = param1.roomId;
         _loc2_.canIgnore = param1.canIgnore;
         _loc2_.userName = param1.userName;
         _SafeStr_4822.push(_loc2_);
         _rootDisplayObject.addChild(_SafeStr_4822[_SafeStr_4822.length - 1]);
         if(_loc3_)
         {
            startAutoScrollToLatest();
         }
         _scrollBar.updateThumbTrack();
      }
      
      public function scrollUpAndSpliceTopItem(param1:int) : void
      {
         if(_SafeStr_4822 && _SafeStr_4822.length > 0)
         {
            _rootDisplayObject.removeChild(_SafeStr_4822[0]);
            _SafeStr_4822.splice(0,1);
            for each(var _loc2_ in _SafeStr_4822)
            {
               _loc2_.y -= param1;
            }
            _scrollBar.updateThumbTrack();
         }
      }
      
      public function get viewPort() : Rectangle
      {
         return _SafeStr_4789;
      }
      
      public function set viewPort(param1:Rectangle) : void
      {
         _SafeStr_4789 = param1;
         _rootDisplayObject.width = param1.width;
         _rootDisplayObject.height = param1.height;
         _rootDisplayObject.scaleX = 1;
         _rootDisplayObject.scaleY = 1;
         if(!_SafeStr_5240)
         {
            _SafeStr_5240 = new Sprite();
            _rootDisplayObject.addChild(_SafeStr_5240);
         }
         updateClipMask();
         updateInputSurface();
         updateScrollBarPosition();
         viewBottom = param1.height;
         if(_SafeStr_5645)
         {
            _SafeStr_6622 = getCurrentBottomPadding();
         }
      }
      
      public function set viewBottom(param1:int) : void
      {
         _rootDisplayObject.y = param1 - _SafeStr_4789.height;
         _scrollBar.height = param1;
         _scrollBar.displayObject.y = _SafeStr_4789.height - param1;
      }
      
      public function set viewWidth(param1:int) : void
      {
         _visibleWidth = param1;
         updateClipMask();
         updateInputSurface();
         updateScrollBarPosition();
      }
      
      public function scrollToBottom() : void
      {
         topY = _historyBuffer.totalHeight - viewPort.height + 300;
         _SafeStr_5645 = true;
         _SafeStr_6622 = 300;
         cancelAutoScrollToLatest();
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_5514;
      }
      
      public function get isMostRecentHistoryMode() : Boolean
      {
         return _SafeStr_5645 || isViewingMostRecentChatsWithBuffer();
      }
      
      public function beginUserScrollInteraction(param1:Boolean = true) : void
      {
         _SafeStr_5645 = false;
         cancelSpringback();
         cancelAutoScrollToLatest();
         if(param1)
         {
            endScrollWheel(false);
         }
      }
      
      public function stopScrollWheel() : void
      {
         endScrollWheel(false);
         cancelSpringback();
         cancelAutoScrollToLatest();
      }
      
      public function update(param1:uint) : void
      {
         var _loc7_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(_SafeStr_8173)
         {
            _SafeStr_6347 += param1;
            _loc7_ = Math.min(1,_SafeStr_6347 / 140);
            _loc3_ = 1 - Math.pow(1 - _loc7_,3);
            _loc4_ = _SafeStr_7455 + (_SafeStr_7297 - _SafeStr_7455) * _loc3_;
            topY = Math.round(_loc4_);
            if(_loc7_ >= 1)
            {
               topY = _SafeStr_7297;
               cancelAutoScrollToLatest();
            }
         }
         if(!_SafeStr_8208)
         {
            return;
         }
         _SafeStr_6430 += param1;
         var _loc5_:Number = Math.min(1,_SafeStr_6430 / 180);
         var _loc2_:Number = 1 - Math.pow(1 - _loc5_,3);
         var _loc6_:Number = _SafeStr_7255 + (_SafeStr_7112 - _SafeStr_7255) * _loc2_;
         topY = Math.round(_loc6_);
         if(_loc5_ >= 1)
         {
            topY = _SafeStr_7112;
            cancelSpringback();
         }
      }
      
      public function startSpringbackIfNeeded() : void
      {
         syncMostRecentHistoryMode();
         cancelAutoScrollToLatest();
         if(_SafeStr_4789 == null)
         {
            cancelSpringback();
            return;
         }
         var _loc1_:Number = getSpringbackTargetTopY();
         if(isNaN(_loc1_) || int(Math.round(_loc1_)) == _SafeStr_4864)
         {
            cancelSpringback();
            return;
         }
         _SafeStr_8208 = true;
         _SafeStr_7255 = _SafeStr_4864;
         _SafeStr_7112 = Math.round(_loc1_);
         _SafeStr_6430 = 0;
      }
      
      private function updateClipMask() : void
      {
         if(_SafeStr_5240 == null || _SafeStr_4789 == null)
         {
            return;
         }
         var _loc1_:int = Math.max(0,Math.min(_SafeStr_4789.width,_visibleWidth));
         _SafeStr_5240.graphics.clear();
         if(_loc1_ <= 0)
         {
            return;
         }
         _SafeStr_5240.graphics.beginFill(16777215);
         _SafeStr_5240.graphics.drawRect(0,0,_loc1_,_SafeStr_4789.height);
         _SafeStr_5240.graphics.endFill();
         _rootDisplayObject.mask = _SafeStr_5240;
      }
      
      private function updateInputSurface() : void
      {
         if(_SafeStr_5775 == null)
         {
            return;
         }
         _SafeStr_5775.graphics.clear();
         if(_SafeStr_4789 == null || _visibleWidth <= 0)
         {
            return;
         }
         _SafeStr_5775.graphics.beginFill(0,0);
         _SafeStr_5775.graphics.drawRect(0,0,_visibleWidth,_SafeStr_4789.height);
         _SafeStr_5775.graphics.endFill();
      }
      
      private function updateScrollBarPosition() : void
      {
         if(_scrollBar == null || _SafeStr_4789 == null)
         {
            return;
         }
         var _loc1_:int = int(_visibleWidth > 0 ? _visibleWidth : _SafeStr_4789.width);
         _scrollBar.displayObject.x = Math.max(0,_loc1_ - _scrollBar.displayObject.width - 0);
      }
      
      private function findSpriteAtY(param1:int) : _SafeCls_2999
      {
         for each(var _loc2_ in _SafeStr_4822)
         {
            if(param1 >= _loc2_.y && param1 <= _loc2_.y + _loc2_.height)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function mouseDragEventHandler(param1:Event) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2999 = null;
         if(!_rootDisplayObject || !_rootDisplayObject.stage)
         {
            return;
         }
         var _loc2_:MouseEvent = MouseEvent(param1);
         switch(_loc2_.type)
         {
            case "mouseDown":
               if(_loc2_.stageY < _rootDisplayObject.y + _SafeStr_4789.height && _loc2_.stageX < _scrollBar.displayObject.x)
               {
                  beginUserScrollInteraction();
                  _scrollBar.cancelScroll();
                  _SafeStr_8511 = _loc2_.stageY;
                  _SafeStr_9626 = topY;
                  _SafeStr_6186 = true;
                  _SafeStr_5066.addEventListener("mouseMove",mouseDragEventHandler,true);
                  _SafeStr_5066.addEventListener("mouseUp",mouseDragEventHandler);
               }
               break;
            case "mouseMove":
               _loc5_ = _loc2_.stageY - _SafeStr_8511;
               topY = _SafeStr_9626 - _loc5_;
               param1.stopImmediatePropagation();
               break;
            case "mouseUp":
               _SafeStr_5066.removeEventListener("mouseMove",mouseDragEventHandler,true);
               _SafeStr_5066.removeEventListener("mouseUp",mouseDragEventHandler);
               _SafeStr_6186 = false;
               _loc4_ = _loc2_.stageY - _SafeStr_8511;
               if(_loc4_ < 1 && _loc4_ > -1)
               {
                  if(hitIgnore(_loc2_.stageX,_loc2_.stageY))
                  {
                     startSpringbackIfNeeded();
                     break;
                  }
                  _loc3_ = findSpriteAtY(_loc2_.stageY);
                  if(_loc3_)
                  {
                     onEntrySpriteClicked(_loc3_);
                     moveIgnore(_loc3_);
                  }
               }
               startSpringbackIfNeeded();
         }
      }
      
      private function mouseWheelEventHandler(param1:MouseEvent) : void
      {
         beginUserScrollInteraction(false);
         scrollWithWheel(param1.delta);
         param1.stopImmediatePropagation();
      }
      
      private function endScrollWheel(param1:Boolean = true) : void
      {
         if(!isScrollingWithWheel)
         {
            return;
         }
         _SafeStr_5344.stop();
         if(param1 && !_SafeStr_6186)
         {
            startSpringbackIfNeeded();
         }
      }
      
      private function get isScrollingWithWheel() : Boolean
      {
         return _SafeStr_5344 != null && _SafeStr_5344.isScrolling;
      }
      
      public function scrollWithWheel(param1:int) : void
      {
         cancelSpringback();
         _SafeStr_5344.scrollWithWheel(param1);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Stage = _rootDisplayObject.stage;
         viewPort = new Rectangle(0,0,_loc2_.stageWidth,_loc2_.stageHeight - 50);
      }
      
      private function onStageResized(param1:Event) : void
      {
         if(_SafeStr_5066)
         {
            viewPort = new Rectangle(0,0,_SafeStr_5066.stageWidth,_SafeStr_5066.stageHeight - 50);
         }
      }
      
      private function getScrollTopY() : Number
      {
         return _SafeStr_4864;
      }
      
      private function setSmoothScrollTopY(param1:Number) : void
      {
         setTopY(int(Math.round(param1)),true);
      }
      
      private function getWheelScrollAxisSize() : Number
      {
         return 1;
      }
      
      private function onWheelScrollCompleted() : void
      {
         if(!_SafeStr_6186)
         {
            startSpringbackIfNeeded();
         }
      }
      
      private function onEntrySpriteClicked(param1:_SafeCls_2999) : void
      {
         if(!_SafeStr_4617)
         {
            return;
         }
         _SafeStr_4617.selectAvatar(param1.roomId,param1.userIndex);
      }
      
      private function moveIgnore(param1:_SafeCls_2999) : void
      {
         if(!_SafeStr_4617 || param1 == _SafeStr_4771)
         {
            return;
         }
         if(!param1.canIgnore || param1.webId < 0 || _SafeStr_4617.sessionDataManager.isIgnored(param1.webId))
         {
            if(_SafeStr_4771 != null)
            {
               _rootDisplayObject.removeChild(_ignore);
               _SafeStr_4771 = null;
            }
            return;
         }
         _ignore.x = param1.x + param1.width + 5;
         _ignore.y = param1.y + (param1.height - _ignore.height) / 2;
         _rootDisplayObject.addChild(_ignore);
         _SafeStr_4771 = param1;
      }
      
      private function hitIgnore(param1:int, param2:int) : Boolean
      {
         if(_SafeStr_4771 == null || param1 < _ignore.x || param1 > _ignore.x + _ignore.width || param2 < _ignore.y || param2 > _ignore.y + _ignore.height)
         {
            return false;
         }
         _SafeStr_4617.localizations.registerParameter("chat.ignore_user.confirm.info","username",_SafeStr_4771.userName);
         var _loc4_:String = _SafeStr_4617.localizations.getLocalization("chat.ignore_user.confirm.title");
         var _loc3_:String = _SafeStr_4617.localizations.getLocalization("chat.ignore_user.confirm.info");
         _SafeStr_4617.windowManager.confirmWithModal(_loc4_,_loc3_,0,ignoreConfirmDialogEventProcessor);
         return true;
      }
      
      private function ignoreConfirmDialogEventProcessor(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_4617.sessionDataManager.ignoreUser(_SafeStr_4771.webId);
         }
         if(_SafeStr_4771 != null)
         {
            _rootDisplayObject.removeChild(_ignore);
            _SafeStr_4771 = null;
         }
      }
      
      private function cancelSpringback() : void
      {
         _SafeStr_8208 = false;
         _SafeStr_6430 = 0;
         _SafeStr_7255 = _SafeStr_4864;
         _SafeStr_7112 = _SafeStr_4864;
      }
      
      private function cancelAutoScrollToLatest() : void
      {
         _SafeStr_8173 = false;
         _SafeStr_6347 = 0;
         _SafeStr_7455 = _SafeStr_4864;
         _SafeStr_7297 = _SafeStr_4864;
      }
      
      private function startAutoScrollToLatest() : void
      {
         if(_SafeStr_4789 == null)
         {
            return;
         }
         cancelSpringback();
         var _loc1_:int = bufferHeight - _SafeStr_4789.height + _SafeStr_6622;
         if(_loc1_ == _SafeStr_4864)
         {
            cancelAutoScrollToLatest();
            return;
         }
         _SafeStr_8173 = true;
         _SafeStr_7455 = _SafeStr_4864;
         _SafeStr_7297 = _loc1_;
         _SafeStr_6347 = 0;
      }
      
      private function syncMostRecentHistoryMode() : void
      {
         if(isViewingMostRecentChatsWithBuffer())
         {
            _SafeStr_5645 = true;
            _SafeStr_6622 = getCurrentBottomPadding();
         }
         else
         {
            _SafeStr_5645 = false;
         }
      }
      
      private function getCurrentBottomPadding() : int
      {
         if(_SafeStr_4789 == null)
         {
            return 0;
         }
         return _SafeStr_4864 - bufferHeight + _SafeStr_4789.height;
      }
      
      private function isViewingMostRecentChatsWithBuffer() : Boolean
      {
         return _SafeStr_4789 != null && getCurrentBottomPadding() >= 100;
      }
      
      private function getSpringbackTargetTopY() : Number
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(_SafeStr_4789 == null || bufferHeight <= 0)
         {
            return NaN;
         }
         var _loc3_:int = Math.min(200,bufferHeight);
         var _loc1_:int = Math.min(200,bufferHeight);
         if(_loc3_ <= 0 && _loc1_ <= 0)
         {
            return NaN;
         }
         if(_loc3_ > 0)
         {
            _loc2_ = _loc3_ - _SafeStr_4789.height;
            if(_SafeStr_4864 < _loc2_)
            {
               return _loc2_;
            }
         }
         if(_loc1_ > 0)
         {
            _loc4_ = bufferHeight - _loc1_;
            if(_SafeStr_4864 > _loc4_)
            {
               return _loc4_;
            }
         }
         return NaN;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2418 = "_-G1t"
 * @identifier _SafeCls_2999 = "_-h1R"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4771 = "_-92y"
 * @identifier _SafeStr_4789 = "_-J1q"
 * @identifier _SafeStr_4822 = "_-rB"
 * @identifier _SafeStr_4864 = "_-a1g"
 * @identifier _SafeStr_5066 = "_-E2l"
 * @identifier _SafeStr_5240 = "_-G2h"
 * @identifier _SafeStr_5344 = "_-A2z"
 * @identifier _SafeStr_5514 = "_-I2z"
 * @identifier _SafeStr_5645 = "_-9T"
 * @identifier _SafeStr_5775 = "_-a2I"
 * @identifier _SafeStr_6186 = "_-2x"
 * @identifier _SafeStr_6347 = "_-K1r"
 * @identifier _SafeStr_6430 = "_-A1j"
 * @identifier _SafeStr_6622 = "_-q3"
 * @identifier _SafeStr_7112 = "_-Z2p"
 * @identifier _SafeStr_7255 = "_-b1J"
 * @identifier _SafeStr_7297 = "_-J2X"
 * @identifier _SafeStr_7455 = "_-d1d"
 * @identifier _SafeStr_8173 = "_-61O"
 * @identifier _SafeStr_8208 = "_-c1F"
 * @identifier _SafeStr_8511 = "_-gT"
 * @identifier _SafeStr_9626 = "_-12G"
 * @identifier _SafeStr_10363 = "_-n1g"
 * @identifier _SafeStr_10801 = "_-iz"
 * @identifier _SafeStr_11400 = "_-i1C"
 */
