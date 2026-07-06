package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.graphics.GraphicContext;
   import com.sulake.core.window.graphics.IGraphicContext;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   
   public class DesktopController extends ActivatorController implements _SafeCls_1829, _SafeCls_1729
   {
      
      public function DesktopController(param1:String, param2:WindowContext, param3:Rectangle)
      {
         super(param1,0,0,0,param2,param3,null,defaultProcedure,null,null,0);
      }
      
      public function get mouseX() : int
      {
         return getDisplayObject().stage.mouseX;
      }
      
      public function get mouseY() : int
      {
         return getDisplayObject().stage.mouseY;
      }
      
      override public function set parent(param1:_SafeCls_1728) : void
      {
         throw new Error("Desktop window doesn\'t have parent!");
      }
      
      override public function set procedure(param1:Function) : void
      {
         _SafeStr_5594 = param1 ?? defaultProcedure;
      }
      
      override public function get host() : _SafeCls_1728
      {
         return this;
      }
      
      override public function get desktop() : _SafeCls_1829
      {
         return this;
      }
      
      override public function getGraphicContext(param1:Boolean) : IGraphicContext
      {
         if(param1 && !_SafeStr_4573)
         {
            _SafeStr_4573 = new GraphicContext("GC {" + _name + "}",256,rectangle);
            GraphicContext(_SafeStr_4573).mouseEnabled = true;
            GraphicContext(_SafeStr_4573).doubleClickEnabled = true;
         }
         return _SafeStr_4573;
      }
      
      public function getActiveWindow() : _SafeCls_1728
      {
         return getActiveChild();
      }
      
      public function setActiveWindow(param1:_SafeCls_1728) : _SafeCls_1728
      {
         return setActiveChild(param1);
      }
      
      public function getDisplayObject() : DisplayObject
      {
         return getGraphicContext(true) as DisplayObject;
      }
      
      public function setDisplayObject(param1:DisplayObject) : void
      {
         getGraphicContext(true).setDisplayObject(param1);
      }
      
      override public function invalidate(param1:Rectangle = null) : void
      {
      }
      
      private function defaultProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4573 = "_-os"
 * @identifier _SafeStr_5594 = "_-S2G"
 */
