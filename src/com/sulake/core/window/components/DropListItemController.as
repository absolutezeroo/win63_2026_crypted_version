package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.utils.tablet.ITouchAwareWindow;
   import flash.geom.Rectangle;
   
   public class DropListItemController extends ContainerButtonController implements _SafeCls_2043, ITouchAwareWindow
   {
      
      public function DropListItemController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      public function get menu() : _SafeCls_2308
      {
         var _loc1_:_SafeCls_1728 = parent;
         while(_loc1_)
         {
            if(_loc1_ is _SafeCls_2308)
            {
               break;
            }
            _loc1_ = _loc1_.parent;
         }
         return _loc1_ as _SafeCls_2308;
      }
      
      public function get value() : _SafeCls_1728
      {
         return getChildAt(0);
      }
      
      public function set value(param1:_SafeCls_1728) : void
      {
         var _loc2_:_SafeCls_1728 = getChildAt(0);
         if(_loc2_ != param1)
         {
            removeChildAt(0);
            if(param1)
            {
               addChild(param1);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2043 = "_-X1y"
 * @identifier _SafeCls_2308 = "_-Q1V"
 */
