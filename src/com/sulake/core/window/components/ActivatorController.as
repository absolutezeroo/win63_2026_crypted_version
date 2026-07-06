package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Rectangle;
   
   public class ActivatorController extends ContainerController
   {
      
      protected var _SafeStr_6369:_SafeCls_1728;
      
      public function ActivatorController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         if(param2.type == "WE_CHILD_ACTIVATED")
         {
            setActiveChild(param1 as _SafeCls_1728);
         }
         else if(param2.type == "WE_PARENT_ACTIVATED")
         {
            return true;
         }
         return super.update(param1,param2);
      }
      
      public function getActiveChild() : _SafeCls_1728
      {
         return _SafeStr_6369;
      }
      
      public function setActiveChild(param1:_SafeCls_1728) : _SafeCls_1728
      {
         if(param1.parent != this)
         {
            while(true)
            {
               param1 = param1.parent;
               if(param1 == null)
               {
                  break;
               }
               if(param1.parent != this)
               {
                  continue;
               }
            }
            throw new Error("Window passed to activator is not a child!");
         }
         var _loc2_:_SafeCls_1728 = _SafeStr_6369;
         if(_SafeStr_6369 != param1)
         {
            if(_SafeStr_6369 != null)
            {
               if(!_SafeStr_6369.disposed)
               {
                  _SafeStr_6369.deactivate();
               }
            }
            _SafeStr_6369 = param1;
            if(getChildIndex(param1) != numChildren - 1)
            {
               setChildIndex(param1,numChildren - 1);
            }
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_6369 = "_-W1q"
 */
