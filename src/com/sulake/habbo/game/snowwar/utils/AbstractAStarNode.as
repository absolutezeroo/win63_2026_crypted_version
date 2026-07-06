package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.habbo.game.snowwar.arena.IGameObject;
   
   public class AbstractAStarNode implements IAStarNode
   {
      
      private var _referenceNumber:int = -1;
      
      private var _nodeDirection8:Direction8;
      
      private var _parentNode:IAStarNode;
      
      private var _SafeStr_7434:int;
      
      private var _SafeStr_7385:int;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function AbstractAStarNode()
      {
         super();
      }
      
      public function dispose() : void
      {
         _nodeDirection8 = null;
         _parentNode = null;
         _SafeStr_7434 = 0;
         _SafeStr_7385 = 0;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get nodeDirection() : Direction8
      {
         return _nodeDirection8;
      }
      
      public function set nodeDirection(param1:Direction8) : void
      {
         _nodeDirection8 = param1;
      }
      
      public function get parentNode() : IAStarNode
      {
         return _parentNode;
      }
      
      public function set parentNode(param1:IAStarNode) : void
      {
         this._parentNode = param1;
      }
      
      public function get nodeCostToGoal() : int
      {
         return _SafeStr_7434;
      }
      
      public function set nodeCostToGoal(param1:int) : void
      {
         this._SafeStr_7434 = param1;
      }
      
      public function get nodeCostFromStart() : int
      {
         return _SafeStr_7385;
      }
      
      public function set nodeCostFromStart(param1:int) : void
      {
         this._SafeStr_7385 = param1;
      }
      
      public function compareTo(param1:AbstractAStarNode) : int
      {
         var _loc3_:int = _SafeStr_7385 + _SafeStr_7434;
         var _loc2_:int = param1._SafeStr_7385 + param1._SafeStr_7434;
         if(_loc3_ < _loc2_)
         {
            return -1;
         }
         if(_loc3_ > _loc2_)
         {
            return 1;
         }
         return 0;
      }
      
      public function distanceTo(param1:IAStarNode) : int
      {
         return 0;
      }
      
      public function directionTo(param1:IAStarNode) : Direction8
      {
         return null;
      }
      
      public function getNodeAt(param1:Direction8) : IAStarNode
      {
         return null;
      }
      
      public function directionIsBlocked(param1:Direction8, param2:IGameObject) : Boolean
      {
         return false;
      }
      
      public function getPathCost(param1:Direction8, param2:IGameObject) : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7385 = "_-Of"
 * @identifier _SafeStr_7434 = "_-21B"
 */
