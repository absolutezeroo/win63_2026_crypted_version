package com.sulake.core.window
{
   import com.sulake.core.window.utils.IIterable;
   import flash.geom.Point;
   
   public interface _SafeCls_1828 extends _SafeCls_1728, IIterable
   {
      
      function get numChildren() : int;
      
      function addChild(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function addChildAt(param1:_SafeCls_1728, param2:int) : _SafeCls_1728;
      
      function removeChild(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function removeChildAt(param1:int) : _SafeCls_1728;
      
      function setChildIndex(param1:_SafeCls_1728, param2:int) : void;
      
      function swapChildren(param1:_SafeCls_1728, param2:_SafeCls_1728) : void;
      
      function swapChildrenAt(param1:int, param2:int) : void;
      
      function groupChildrenWithID(param1:uint, param2:Array, param3:int = 0) : uint;
      
      function groupChildrenWithTag(param1:String, param2:Array, param3:int = 0) : uint;
      
      function getChildUnderPoint(param1:Point) : _SafeCls_1728;
      
      function groupChildrenUnderPoint(param1:Point, param2:Array) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 */
