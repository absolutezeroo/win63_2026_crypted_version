package com.sulake.core.window.utils
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class WindowRectLimits implements IRectLimiter
   {
      
      private var _minWidth:int = -2147483648;
      
      private var _maxWidth:int = 2147483647;
      
      private var _SafeStr_5101:int = -2147483648;
      
      private var _SafeStr_5054:int = 2147483647;
      
      private var _SafeStr_4743:_SafeCls_1728;
      
      public function WindowRectLimits(param1:_SafeCls_1728)
      {
         super();
         _SafeStr_4743 = param1;
      }
      
      public function get minWidth() : int
      {
         return _minWidth;
      }
      
      public function get maxWidth() : int
      {
         return _maxWidth;
      }
      
      public function get minHeight() : int
      {
         return _SafeStr_5101;
      }
      
      public function get maxHeight() : int
      {
         return _SafeStr_5054;
      }
      
      public function set minWidth(param1:int) : void
      {
         _minWidth = param1;
         if(_minWidth > -2147483648 && !_SafeStr_4743.disposed && _SafeStr_4743.width < _minWidth)
         {
            _SafeStr_4743.width = _minWidth;
         }
      }
      
      public function set maxWidth(param1:int) : void
      {
         _maxWidth = param1;
         if(_maxWidth < 2147483647 && !_SafeStr_4743.disposed && _SafeStr_4743.width > _maxWidth)
         {
            _SafeStr_4743.width = _maxWidth;
         }
      }
      
      public function set minHeight(param1:int) : void
      {
         _SafeStr_5101 = param1;
         if(_SafeStr_5101 > -2147483648 && !_SafeStr_4743.disposed && _SafeStr_4743.height < _SafeStr_5101)
         {
            _SafeStr_4743.height = _SafeStr_5101;
         }
      }
      
      public function set maxHeight(param1:int) : void
      {
         _SafeStr_5054 = param1;
         if(_SafeStr_5054 < 2147483647 && !_SafeStr_4743.disposed && _SafeStr_4743.height > _SafeStr_5054)
         {
            _SafeStr_4743.height = _SafeStr_5054;
         }
      }
      
      public function get isEmpty() : Boolean
      {
         return _minWidth == -2147483648 && _maxWidth == 2147483647 && _SafeStr_5101 == -2147483648 && _SafeStr_5054 == 2147483647;
      }
      
      public function setEmpty() : void
      {
         _minWidth = -2147483648;
         _maxWidth = 2147483647;
         _SafeStr_5101 = -2147483648;
         _SafeStr_5054 = 2147483647;
      }
      
      public function limit() : void
      {
         if(!isEmpty && _SafeStr_4743)
         {
            if(_SafeStr_4743.width < _minWidth)
            {
               _SafeStr_4743.width = _minWidth;
            }
            else if(_SafeStr_4743.width > _maxWidth)
            {
               _SafeStr_4743.width = _maxWidth;
            }
            if(_SafeStr_4743.height < _SafeStr_5101)
            {
               _SafeStr_4743.height = _SafeStr_5101;
            }
            else if(_SafeStr_4743.height > _SafeStr_5054)
            {
               _SafeStr_4743.height = _SafeStr_5054;
            }
         }
      }
      
      public function assign(param1:int, param2:int, param3:int, param4:int) : void
      {
         _minWidth = param1;
         _maxWidth = param2;
         _SafeStr_5101 = param3;
         _SafeStr_5054 = param4;
         limit();
      }
      
      public function clone(param1:_SafeCls_1728) : WindowRectLimits
      {
         var _loc2_:WindowRectLimits = new WindowRectLimits(param1);
         _loc2_._minWidth = _minWidth;
         _loc2_._maxWidth = _maxWidth;
         _loc2_._SafeStr_5101 = _SafeStr_5101;
         _loc2_._SafeStr_5054 = _SafeStr_5054;
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_5054 = "_-32H"
 * @identifier _SafeStr_5101 = "_-vx"
 */
