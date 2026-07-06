package com.sulake.habbo.freeflowchat.viewer.simulation
{
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.geom.Rectangle;
   
   public class ChatBubbleSimulationEntity
   {
      
      public static const VISUALIZATION_OVERLAP_VERTICAL:int = 10;
      
      protected const MOVE_NEGATIVE_FEEDBACK:Number = 0.1;
      
      protected var _visualization:PooledChatBubble;
      
      protected var _SafeStr_4555:Number;
      
      protected var _SafeStr_4557:Number;
      
      protected var _SafeStr_4592:Rectangle = new Rectangle();
      
      protected var _SafeStr_4610:Rectangle = null;
      
      protected var _SafeStr_7195:Number;
      
      protected var _SafeStr_7004:Number;
      
      protected var _SafeStr_8161:Number;
      
      protected var _SafeStr_7754:Boolean = false;
      
      private const _SafeStr_10792:int = 2500;
      
      private var _SafeStr_6328:Vector.<ChatBubbleSimulationEntity> = new Vector.<ChatBubbleSimulationEntity>(0);
      
      private var _SafeStr_9983:Boolean = false;
      
      public function ChatBubbleSimulationEntity(param1:PooledChatBubble, param2:Boolean = false)
      {
         super();
         _visualization = param1;
         var _loc3_:Rectangle = param1.overlap;
         _SafeStr_4555 = param1.x + (_loc3_ ? _loc3_.x : 0);
         _SafeStr_4557 = param1.y + (_loc3_ ? _loc3_.y : 0);
         _SafeStr_4592.x = _SafeStr_4555;
         _SafeStr_4592.y = _SafeStr_4557;
         _SafeStr_4592.width = _visualization.width - (_loc3_ ? _loc3_.x + _loc3_.width : 0);
         _SafeStr_4592.height = _visualization.displayedHeight - 10 - (_loc3_ ? _loc3_.y + _loc3_.height : 0);
         if(_visualization.minHeight != -1)
         {
            _SafeStr_4592.height = _visualization.minHeight;
         }
         if(param2)
         {
            _SafeStr_4610 = new Rectangle();
            _SafeStr_4610.width = _SafeStr_4592.width + 2 * 2500;
            _SafeStr_4610.height = _visualization.minHeight != -1 ? _visualization.minHeight : _SafeStr_4592.height / 2;
            _SafeStr_4610.x = _SafeStr_4592.x - 2500;
            _SafeStr_4610.y = _SafeStr_4592.y;
         }
         _SafeStr_8161 = _visualization.scrolledUserPositionX;
      }
      
      public function dispose() : void
      {
         if(_visualization)
         {
            _visualization.readyToRecycle = true;
         }
         _visualization = null;
         _SafeStr_4592 = null;
         _SafeStr_6328 = null;
         _SafeStr_4610 = null;
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_4557 = param1;
         _SafeStr_4592.y = _SafeStr_4557;
         if(_SafeStr_4610)
         {
            _SafeStr_4610.y = _SafeStr_4592.y;
         }
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_4555 += (param1 - _SafeStr_4555) * (1 - 0.1);
         _SafeStr_4592.x = _SafeStr_4555;
         if(_SafeStr_4610)
         {
            _SafeStr_4610.x = _SafeStr_4592.x - 2500;
         }
      }
      
      public function get visualRect() : Rectangle
      {
         return _SafeStr_4592;
      }
      
      public function get wideRect() : Rectangle
      {
         return _SafeStr_4610 ? _SafeStr_4610 : _SafeStr_4592;
      }
      
      public function get hasWideRect() : Boolean
      {
         return _SafeStr_4610 != null;
      }
      
      public function get centerX() : Number
      {
         return _SafeStr_4555 + _SafeStr_4592.width / 2;
      }
      
      public function initializePosition(param1:Number, param2:Number) : void
      {
         var _loc3_:Rectangle = _visualization.overlap;
         _SafeStr_4555 = param1 + (_loc3_ ? _loc3_.x : 0);
         _SafeStr_4557 = param2 + (_loc3_ ? _loc3_.y : 0);
         _SafeStr_4592.x = _SafeStr_4555;
         _SafeStr_4592.y = _SafeStr_4557;
         if(_SafeStr_4610)
         {
            _SafeStr_4610.x = _SafeStr_4592.x - 2500;
            _SafeStr_4610.y = _SafeStr_4592.y;
         }
      }
      
      public function addHorizontalImpulse(param1:Number) : void
      {
         _SafeStr_7195 += param1;
      }
      
      public function addCollisionHandled(param1:ChatBubbleSimulationEntity) : void
      {
         _SafeStr_6328.push(param1);
      }
      
      public function hasCollidedWith(param1:ChatBubbleSimulationEntity) : Boolean
      {
         return _SafeStr_6328.indexOf(param1) != -1;
      }
      
      public function addVerticalImpulse(param1:Number) : void
      {
         _SafeStr_7004 += param1;
      }
      
      public function applyImpulseForces(param1:int) : void
      {
         x += _SafeStr_7195;
         y += Math.max(_SafeStr_7004,-param1);
      }
      
      public function resetSimulationStep() : void
      {
         _SafeStr_7195 = 0;
         _SafeStr_7004 = 0;
         _SafeStr_6328 = new Vector.<ChatBubbleSimulationEntity>(0);
      }
      
      public function syncToVisualization(param1:Boolean = false) : void
      {
         var _loc2_:Rectangle = _visualization.overlap;
         param1 ||= _SafeStr_7754;
         _SafeStr_7754 = false;
         if(!param1)
         {
            _visualization.moveTo(int(_SafeStr_4555 - (_loc2_ ? _loc2_.x : 0)),int(_SafeStr_4557 - (_loc2_ ? _loc2_.y : 0)));
         }
         else
         {
            _visualization.warpTo(int(_SafeStr_4555 - (_loc2_ ? _loc2_.x : 0)),int(_SafeStr_4557 - (_loc2_ ? _loc2_.y : 0)));
         }
      }
      
      public function syncToUserScreenPosition() : void
      {
         var _loc2_:Number = _visualization.scrolledUserPositionX;
         var _loc1_:Number = _loc2_ - _SafeStr_8161;
         if(_loc1_ != 0)
         {
            _SafeStr_4555 += _loc1_;
            _SafeStr_4592.x += _loc1_;
            if(_SafeStr_4610)
            {
               _SafeStr_4610.x += _loc1_;
            }
            _SafeStr_8161 = _loc2_;
            _SafeStr_7754 = true;
         }
      }
      
      public function set fullHeightCollision(param1:Boolean) : void
      {
         if(_SafeStr_4610)
         {
            _SafeStr_4610.height = param1 ? _SafeStr_4592.height : _SafeStr_4592.height / 2;
         }
      }
      
      public function get visualizationHasHitMargin() : Boolean
      {
         return _visualization.hasHitDesktopMargin;
      }
      
      public function set readyToRecycle(param1:Boolean) : void
      {
         _visualization.readyToRecycle = param1;
      }
      
      public function get readyToRecycle() : Boolean
      {
         return _visualization.readyToRecycle;
      }
      
      public function get timeStamp() : uint
      {
         return _visualization.timeStamp;
      }
      
      public function get isSpacer() : Boolean
      {
         return _SafeStr_9983;
      }
      
      public function set isSpacer(param1:Boolean) : void
      {
         _SafeStr_9983 = param1;
      }
      
      public function intersectsWith(param1:ChatBubbleSimulationEntity) : Boolean
      {
         if(_SafeStr_4610)
         {
            return _SafeStr_4592.intersects(param1._SafeStr_4592) || _SafeStr_4610.intersects(param1.wideRect);
         }
         if(param1._SafeStr_4610)
         {
            return _SafeStr_4592.intersects(param1._SafeStr_4592) || _SafeStr_4592.intersects(param1._SafeStr_4610);
         }
         return _SafeStr_4592.intersects(param1._SafeStr_4592);
      }
      
      public function visualIntertersectsWith(param1:ChatBubbleSimulationEntity) : Boolean
      {
         return _SafeStr_4592.intersects(param1._SafeStr_4592);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4592 = "_-lX"
 * @identifier _SafeStr_4610 = "_-Kr"
 * @identifier _SafeStr_6328 = "_-H1a"
 * @identifier _SafeStr_7004 = "_-M2n"
 * @identifier _SafeStr_7195 = "_-z15"
 * @identifier _SafeStr_7754 = "_-01k"
 * @identifier _SafeStr_8161 = "_-7M"
 * @identifier _SafeStr_9983 = "_-F1C"
 * @identifier _SafeStr_10792 = "_-Z2m"
 */
