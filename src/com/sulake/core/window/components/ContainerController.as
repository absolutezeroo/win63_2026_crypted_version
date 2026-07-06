package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.graphics.GraphicContext;
   import com.sulake.core.window.graphics.IGraphicContext;
   import com.sulake.core.window.iterators.ContainerIterator;
   import com.sulake.core.window.utils.IIterator;
   import flash.geom.Rectangle;
   
   public class ContainerController extends WindowController implements _SafeCls_1828
   {
      
      public function ContainerController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_4832 = _background || testParamFlag(1) || !testParamFlag(16);
      }
      
      public function get iterator() : IIterator
      {
         return new ContainerIterator(this);
      }
      
      override public function getGraphicContext(param1:Boolean) : IGraphicContext
      {
         if(param1 && !_SafeStr_4573)
         {
            _SafeStr_4573 = new GraphicContext("GC {" + _name + "}",testParamFlag(16) ? 4 : 1,rectangle);
            _SafeStr_4573.visible = _SafeStr_5208;
         }
         return _SafeStr_4573;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4573 = "_-os"
 * @identifier _SafeStr_4832 = "_-02L"
 * @identifier _SafeStr_5208 = "_-ze"
 */
