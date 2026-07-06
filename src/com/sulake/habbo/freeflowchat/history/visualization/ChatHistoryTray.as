package com.sulake.habbo.freeflowchat.history.visualization
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class ChatHistoryTray implements _SafeCls_47, _SafeCls_64
   {
      
      private static const ANIMATION_DURATION_MS:int = 140;
      
      private static const ROOM_MOUSE_BLOCK_HANDLE_ID:String = "freeflow_chat_history_handle";
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _SafeStr_4934:ChatHistoryScrollView;
      
      private var _tab:Sprite;
      
      private var _SafeStr_5047:Bitmap;
      
      private var _SafeStr_4772:Bitmap;
      
      private var _tabHandleHitArea:Sprite;
      
      private var _bg:Bitmap;
      
      private var _openedWidth:int;
      
      private var _currentWidth:Number = 0;
      
      private var _isOpen:Boolean = false;
      
      private var _SafeStr_5118:Boolean = false;
      
      private var _isRegisteredForUpdates:Boolean = false;
      
      private var _hasOpenedInRoom:Boolean = false;
      
      private var _SafeStr_9846:Boolean = false;
      
      private var _animationStartWidth:Number = 0;
      
      private var _animationTargetWidth:int = 0;
      
      private var _SafeStr_6965:int = 0;
      
      public function ChatHistoryTray(param1:HabboFreeFlowChat, param2:ChatHistoryScrollView)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_4934 = param2;
         _rootDisplayObject = new Sprite();
         _SafeStr_5047 = new Bitmap();
         _SafeStr_5047.bitmapData = BitmapData(_SafeStr_4617.assets.getAssetByName("tray_bar").content);
         _SafeStr_5047.width = _SafeStr_5047.bitmapData.width;
         _SafeStr_5047.height = 0;
         _SafeStr_5047.scaleX = 1;
         _SafeStr_5047.x = -_SafeStr_5047.bitmapData.width;
         _SafeStr_4772 = new Bitmap();
         _SafeStr_4772.bitmapData = BitmapData(_SafeStr_4617.assets.getAssetByName("tray_handle_open").content);
         _SafeStr_4772.scaleX = 1;
         _SafeStr_4772.scaleY = 1;
         _SafeStr_4772.x = -0;
         _SafeStr_4772.y = 350;
         _SafeStr_4772.visible = false;
         _tabHandleHitArea = new Sprite();
         _tabHandleHitArea.visible = false;
         _tabHandleHitArea.addEventListener("click",tabHandleClickedEventHandler);
         refreshTabHandleHitArea();
         _tab = new Sprite();
         _tab.scaleX = 1;
         _tab.scaleY = 1;
         _tab.visible = true;
         _tab.addChild(_SafeStr_5047);
         _tab.addChild(_SafeStr_4772);
         _tab.addChild(_tabHandleHitArea);
         _rootDisplayObject.addChild(_tab);
         _bg = new Bitmap();
         _bg.bitmapData = new BitmapData(1,1,true,2720277278);
         _bg.width = 0;
         _bg.height = 0;
         _rootDisplayObject.addChild(_bg);
         _rootDisplayObject.addEventListener("addedToStage",onAddedToStage);
         _openedWidth = 350 + 62 + 1;
         applyTrayWidth(0);
      }
      
      public function dispose() : void
      {
         _SafeStr_4617.disableRoomMouseEventsLeftOfX(0);
         removeRoomMouseBlockRect();
         if(_rootDisplayObject)
         {
            _rootDisplayObject.removeEventListener("addedToStage",onAddedToStage);
            _SafeStr_4934.deactivateScrolling();
            _tabHandleHitArea.removeEventListener("click",tabHandleClickedEventHandler);
         }
         if(_isRegisteredForUpdates && _SafeStr_4617)
         {
            _SafeStr_4617.removeUpdateReceiver(this);
         }
         _SafeStr_5118 = false;
         _isRegisteredForUpdates = false;
         _rootDisplayObject = null;
      }
      
      public function get disposed() : Boolean
      {
         return _rootDisplayObject == null;
      }
      
      public function get rootDisplayObject() : DisplayObjectContainer
      {
         return _rootDisplayObject;
      }
      
      public function resize(param1:int, param2:int) : void
      {
         _tab.height = param2 - 50;
         _SafeStr_5047.height = param2 - 50;
         _bg.height = param2 - 50;
         _tab.scaleY = 1;
         _SafeStr_4772.scaleY = 1;
         _SafeStr_4772.y = param2 - 215;
         applyTrayWidth(int(Math.round(_currentWidth)));
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         resize(_rootDisplayObject.stage.stageWidth,_rootDisplayObject.stage.stageHeight);
      }
      
      public function toggleHistoryVisibility() : void
      {
         if(_rootDisplayObject == null || _SafeStr_4934 == null)
         {
            return;
         }
         if(_isOpen)
         {
            startClosing();
         }
         else
         {
            startOpening();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_isOpen != param1)
         {
            toggleHistoryVisibility();
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         if(_isOpen || _SafeStr_5118)
         {
            _SafeStr_4934.update(param1);
         }
         if(_SafeStr_5118)
         {
            _SafeStr_6965 += param1;
            _loc3_ = Math.min(1,_SafeStr_6965 / 140);
            _loc2_ = 1 - Math.pow(1 - _loc3_,3);
            _loc4_ = _animationStartWidth + (_animationTargetWidth - _animationStartWidth) * _loc2_;
            applyTrayWidth(int(Math.round(_loc4_)));
            if(_loc3_ >= 1)
            {
               _SafeStr_5118 = false;
               applyTrayWidth(_animationTargetWidth);
               if(_animationTargetWidth == 0)
               {
                  finishClosing();
               }
            }
         }
         refreshUpdateRegistration();
      }
      
      private function tabHandleClickedEventHandler(param1:MouseEvent) : void
      {
         if(_tabHandleHitArea.visible)
         {
            toggleHistoryVisibility();
         }
      }
      
      private function startOpening() : void
      {
         _isOpen = true;
         if(_SafeStr_4934.rootDisplayObject.parent != _rootDisplayObject)
         {
            _rootDisplayObject.addChild(_SafeStr_4934.rootDisplayObject);
         }
         if(!_SafeStr_4934.isActive)
         {
            if(!_hasOpenedInRoom || _SafeStr_9846)
            {
               _SafeStr_4934.scrollToBottom();
            }
            _SafeStr_4934.activateView();
            _hasOpenedInRoom = true;
         }
         _SafeStr_4934.activateScrolling();
         _SafeStr_4772.bitmapData = BitmapData(_SafeStr_4617.assets.getAssetByName("tray_handle_close").content);
         if(shouldAnimate())
         {
            beginWidthAnimation(_openedWidth);
         }
         else
         {
            _SafeStr_5118 = false;
            applyTrayWidth(_openedWidth);
            refreshUpdateRegistration();
         }
      }
      
      private function startClosing() : void
      {
         _isOpen = false;
         _SafeStr_9846 = _SafeStr_4934.isMostRecentHistoryMode;
         _SafeStr_4934.deactivateScrolling();
         if(shouldAnimate())
         {
            beginWidthAnimation(0);
         }
         else
         {
            _SafeStr_5118 = false;
            applyTrayWidth(0);
            finishClosing();
            refreshUpdateRegistration();
         }
      }
      
      private function finishClosing() : void
      {
         if(_SafeStr_4934.rootDisplayObject.parent == _rootDisplayObject)
         {
            _rootDisplayObject.removeChild(_SafeStr_4934.rootDisplayObject);
         }
         _SafeStr_4934.deactivateView();
         _SafeStr_4772.bitmapData = BitmapData(_SafeStr_4617.assets.getAssetByName("tray_handle_open").content);
         _SafeStr_4772.visible = false;
         _tabHandleHitArea.visible = false;
         refreshTabHandleHitArea();
      }
      
      private function beginWidthAnimation(param1:int) : void
      {
         _animationStartWidth = _currentWidth;
         _animationTargetWidth = param1;
         _SafeStr_6965 = 0;
         if(_animationStartWidth == _animationTargetWidth)
         {
            _SafeStr_5118 = false;
            applyTrayWidth(param1);
            if(param1 == 0)
            {
               finishClosing();
            }
            refreshUpdateRegistration();
            return;
         }
         _SafeStr_5118 = true;
         refreshUpdateRegistration();
      }
      
      private function applyTrayWidth(param1:int) : void
      {
         var _loc2_:int = Math.max(0,Math.min(_openedWidth,param1));
         _currentWidth = _loc2_;
         _bg.width = _loc2_;
         _SafeStr_5047.x = _loc2_ > 0 ? _loc2_ : -_SafeStr_5047.bitmapData.width;
         _SafeStr_4772.x = _loc2_ > 0 ? _loc2_ - 0 + _SafeStr_5047.bitmapData.width : -0;
         _SafeStr_4772.visible = _loc2_ > 0;
         _tabHandleHitArea.visible = _loc2_ > 0;
         _SafeStr_4934.viewWidth = _loc2_;
         refreshTabHandleHitArea();
         _SafeStr_4617.disableRoomMouseEventsLeftOfX(_loc2_ > 0 ? _loc2_ + _SafeStr_5047.bitmapData.width : 0);
         updateRoomMouseBlockRect();
      }
      
      private function refreshUpdateRegistration() : void
      {
         var _loc1_:Boolean = _SafeStr_4617 != null && (_isOpen || _SafeStr_5118);
         if(_loc1_ == _isRegisteredForUpdates)
         {
            return;
         }
         if(_loc1_)
         {
            _SafeStr_4617.registerUpdateReceiver(this,1);
         }
         else
         {
            _SafeStr_4617.removeUpdateReceiver(this);
         }
         _isRegisteredForUpdates = _loc1_;
      }
      
      private function shouldAnimate() : Boolean
      {
         return _rootDisplayObject != null && _rootDisplayObject.stage != null;
      }
      
      private function refreshTabHandleHitArea() : void
      {
         if(_tabHandleHitArea == null || _SafeStr_4772 == null || _SafeStr_4772.bitmapData == null)
         {
            return;
         }
         _tabHandleHitArea.x = _SafeStr_4772.x;
         _tabHandleHitArea.y = _SafeStr_4772.y;
         _tabHandleHitArea.graphics.clear();
         _tabHandleHitArea.graphics.beginFill(0,0);
         _tabHandleHitArea.graphics.drawRect(0,0,_SafeStr_4772.width,_SafeStr_4772.height);
         _tabHandleHitArea.graphics.endFill();
      }
      
      private function updateRoomMouseBlockRect() : void
      {
         if(_SafeStr_4617 == null || _SafeStr_4617.roomEngine == null || _tabHandleHitArea == null || !_tabHandleHitArea.visible || _rootDisplayObject == null || _rootDisplayObject.stage == null)
         {
            removeRoomMouseBlockRect();
            return;
         }
         var _loc1_:Rectangle = _tabHandleHitArea.getBounds(_rootDisplayObject.stage);
         if(_loc1_ == null || _loc1_.isEmpty())
         {
            removeRoomMouseBlockRect();
            return;
         }
         _SafeStr_4617.roomEngine.setMouseEventsDisabledRect("freeflow_chat_history_handle",_loc1_);
      }
      
      private function removeRoomMouseBlockRect() : void
      {
         if(_SafeStr_4617 != null && _SafeStr_4617.roomEngine != null)
         {
            _SafeStr_4617.roomEngine.removeMouseEventsDisabledRect("freeflow_chat_history_handle");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4772 = "_-G4"
 * @identifier _SafeStr_4934 = "_-FQ"
 * @identifier _SafeStr_5047 = "_-Q27"
 * @identifier _SafeStr_5118 = "_-C2S"
 * @identifier _SafeStr_6965 = "_-ue"
 * @identifier _SafeStr_9846 = "_-kq"
 */
