package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Rectangle;
   
   public class ScrollBarLiftController extends InteractiveController implements _SafeCls_1937
   {
      
      protected var _SafeStr_7906:Number = 0;
      
      protected var _SafeStr_7915:Number = 0;
      
      protected var _scrollBar:ScrollBarController;
      
      public function ScrollBarLiftController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         param4 |= 32;
         param4 = uint(param4 | 0x8000);
         param4 = uint(param4 | 0x0101);
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         var _loc12_:_SafeCls_1728 = param7;
         while(_loc12_ != null)
         {
            if(_loc12_ is IScrollbarWindow)
            {
               _scrollBar = ScrollBarController(_loc12_);
               _loc12_ = null;
            }
            else
            {
               _loc12_ = _loc12_.parent;
            }
         }
         if(_scrollBar.horizontal)
         {
            limits.minWidth = width;
         }
         else
         {
            limits.minHeight = height;
         }
      }
      
      public function get scrollbarOffsetX() : Number
      {
         return _SafeStr_7906;
      }
      
      public function get scrollbarOffsetY() : Number
      {
         return _SafeStr_7915;
      }
      
      public function set scrollbarOffsetX(param1:Number) : void
      {
      }
      
      public function set scrollbarOffsetY(param1:Number) : void
      {
      }
      
      override public function offset(param1:Number, param2:Number) : void
      {
         var _loc3_:_SafeCls_1884 = null;
         super.offset(param1,param2);
         _SafeStr_7906 = this.x != 0 ? this.x / (_parent.width - width) : 0;
         _SafeStr_7915 = this.y != 0 ? this.y / (_parent.height - height) : 0;
         if(_parent != _scrollBar)
         {
            _loc3_ = _SafeCls_1884.allocate("WE_CHILD_RELOCATED",this,null);
            _scrollBar.update(this,_loc3_);
            _loc3_.recycle();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1937 = "_-E6"
 * @identifier _SafeStr_7906 = "_-I2F"
 * @identifier _SafeStr_7915 = "_-yF"
 */
