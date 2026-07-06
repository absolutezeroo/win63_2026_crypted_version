package com.sulake.habbo.freeflowchat.viewer
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.viewer.simulation.ChatFlowStage;
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class ChatFlowViewer implements _SafeCls_47, _SafeCls_64
   {
      
      private const VIEW_BOTTOM_DEFAULT:int = 230;
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _SafeStr_4873:ChatFlowStage;
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_9236:int;
      
      private var _SafeStr_7831:int = 0;
      
      private var _runTime:uint = 0;
      
      private var _SafeStr_10384:Number = 0.25;
      
      private var _bubbles:Vector.<PooledChatBubble> = new Vector.<PooledChatBubble>(0);
      
      private var _toRemove:Vector.<PooledChatBubble> = new Vector.<PooledChatBubble>(0);
      
      public function ChatFlowViewer(param1:HabboFreeFlowChat, param2:ChatFlowStage)
      {
         super();
         _rootDisplayObject = new Sprite();
         _SafeStr_4617 = param1;
         _SafeStr_4617.registerUpdateReceiver(this,1);
         _SafeStr_4873 = param2;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4617)
         {
            _SafeStr_4617.removeUpdateReceiver(this);
            _SafeStr_4617 = null;
         }
         _SafeStr_4873 = null;
         _rootDisplayObject = null;
      }
      
      public function get disposed() : Boolean
      {
         return _rootDisplayObject == null && _SafeStr_4617 == null;
      }
      
      public function insertBubble(param1:PooledChatBubble, param2:Point) : void
      {
         var _loc3_:Point = _SafeStr_4617.roomEngine.getRoomCanvasScreenOffset(param1.roomId);
         param1.roomPanOffsetX = _loc3_ != null ? _loc3_.x : 0;
         _SafeStr_7831 = param1.roomPanOffsetX;
         _bubbles.push(param1);
         _rootDisplayObject.addChild(param1);
         param1.warpTo(param2.x,param2.y);
         param1.repositionPointer();
         _SafeStr_9236 = param1.roomId;
      }
      
      public function update(param1:uint) : void
      {
         var _loc6_:int = 0;
         _runTime += param1;
         var _loc3_:Point = _SafeStr_4617.roomEngine.getRoomCanvasScreenOffset(_SafeStr_9236);
         if(_loc3_ != null)
         {
            if(_loc3_.x != _SafeStr_7831 && _bubbles.length > 0)
            {
               for each(var _loc2_ in _bubbles)
               {
                  _loc2_.roomPanOffsetX = _loc3_.x;
               }
            }
            _SafeStr_7831 = _loc3_.x;
         }
         for each(var _loc4_ in _bubbles)
         {
            _loc4_.update(param1);
            if(_loc4_.readyToRecycle)
            {
               _toRemove.push(_loc4_);
            }
         }
         if(_toRemove.length > 0)
         {
            for each(var _loc5_ in _toRemove)
            {
               _rootDisplayObject.removeChild(_loc5_);
               _loc6_ = _bubbles.indexOf(_loc5_);
               _bubbles.splice(_loc6_,1);
               _loc5_.unregister();
               _SafeStr_4617.chatBubbleFactory.recycle(_loc5_);
            }
            _toRemove = new Vector.<PooledChatBubble>(0);
         }
      }
      
      public function get rootDisplayObject() : DisplayObjectContainer
      {
         return _rootDisplayObject;
      }
      
      public function get viewBottom() : int
      {
         if(!_rootDisplayObject.stage)
         {
            return 230;
         }
         return _rootDisplayObject.stage.stageHeight * _SafeStr_10384;
      }
      
      public function resize(param1:int, param2:int) : void
      {
         if(_SafeStr_4873)
         {
            _SafeStr_4873.resize(param1,param2);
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
 * @identifier _SafeStr_4873 = "_-d1x"
 * @identifier _SafeStr_7831 = "_-c1j"
 * @identifier _SafeStr_9236 = "_-hA"
 * @identifier _SafeStr_10384 = "_-Jw"
 */
