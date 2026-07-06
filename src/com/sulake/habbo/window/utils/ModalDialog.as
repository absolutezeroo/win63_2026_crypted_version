package com.sulake.habbo.window.utils
{
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class ModalDialog implements IModalDialog
   {
      
      private static const MODAL_DIALOG_LAYER:int = 3;
      
      private static var _SafeStr_4901:Stage = null;
      
      private static var _windowManager:HabboWindowManagerComponent;
      
      private static var _container:_SafeCls_1828;
      
      private static var _SafeStr_6880:int;
      
      private static const COLOR_TRANSFORM:ColorTransform = new ColorTransform(0.25,0.25,0.25);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5051:_SafeCls_1728;
      
      private var _background:_SafeCls_2133;
      
      public function ModalDialog(param1:HabboWindowManagerComponent, param2:XML)
      {
         super();
         initialiseStaticMembers(param1);
         _background = modalContext.create("","",21,0,1,new Rectangle(0,0,1,1),null,_container,0) as _SafeCls_2133;
         _SafeStr_5051 = _windowManager.buildFromXML(param2,3);
         _container.addChild(_SafeStr_5051);
         _SafeStr_5051.center();
         _container.visible = true;
         refresh();
      }
      
      private static function initialiseStaticMembers(param1:HabboWindowManagerComponent) : void
      {
         if(_SafeStr_4901 == null)
         {
            _windowManager = param1;
            _SafeStr_4901 = _windowManager.context.displayObjectContainer.stage;
            _container = modalContext.create("","",4,0,0,new Rectangle(0,0,1,1),null,null,0) as _SafeCls_1828;
            _SafeStr_4901.addEventListener("resize",onResize);
            _SafeStr_4901.addEventListener("enterFrame",onEnterFrame);
         }
      }
      
      private static function get modalContext() : _SafeCls_1954
      {
         return _windowManager.getWindowContext(3);
      }
      
      private static function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_1829 = null;
         var _loc9_:_SafeCls_1728 = null;
         var _loc3_:_SafeCls_1954 = null;
         var _loc6_:_SafeCls_2133 = null;
         var _loc7_:_SafeCls_1728 = null;
         if(_container == null)
         {
            return;
         }
         var _loc8_:Boolean = _container.numChildren == 0;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = _windowManager.getWindowContext(_loc4_).getDesktopWindow();
            _loc2_.visible = _loc8_;
            if(_loc8_)
            {
               for each(_loc9_ in _loc2_.iterator)
               {
                  _loc9_.invalidate();
               }
            }
            _loc4_++;
         }
         if(_loc8_)
         {
            return;
         }
         var _loc5_:Rectangle = new Rectangle(0,0,Math.max(1,_SafeStr_4901.stageWidth),Math.max(1,_SafeStr_4901.stageHeight));
         _container.rectangle = _loc5_;
         _loc4_ = 0;
         while(_loc4_ < _container.numChildren)
         {
            _loc9_ = _container.getChildAt(_loc4_);
            if(_loc4_ % 2 == 0)
            {
               _loc9_.rectangle = _loc5_;
               _SafeCls_2133(_loc9_).bitmap = null;
            }
            else
            {
               _loc9_.center();
            }
            _loc4_++;
         }
         var _loc1_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,false,0);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc3_ = _windowManager.getWindowContext(_loc4_);
            if(_loc3_ != null)
            {
               try
               {
                  _loc1_.draw(_SafeCls_1729(_loc3_.getDesktopWindow()).getDisplayObject());
               }
               catch(e:SecurityError)
               {
                  _SafeCls_51.log("[ModalDialog] security error while drawing modal dialog:" + e.message);
               }
            }
            _loc4_++;
         }
         _loc1_.colorTransform(_loc1_.rect,COLOR_TRANSFORM);
         _loc4_ = 0;
         while(_loc4_ < _container.numChildren)
         {
            _loc9_ = _container.getChildAt(_loc4_);
            if(_loc4_ % 2 == 0)
            {
               _loc6_ = _loc9_ as _SafeCls_2133;
               if(_loc4_ >= 2)
               {
                  _loc6_.bitmap = _loc1_.clone();
                  _loc1_ = _loc6_.bitmap;
                  _loc7_ = _container.getChildAt(_loc4_ - 1);
                  _loc1_.draw(WindowController(_loc7_).getGraphicContext(true),new Matrix(1,0,0,1,_loc7_.x,_loc7_.y),COLOR_TRANSFORM);
               }
               else
               {
                  _loc6_.bitmap = _loc1_;
               }
            }
            _loc9_.visible = _loc4_ >= _container.numChildren - 2;
            _loc9_.invalidate();
            _loc4_++;
         }
      }
      
      private static function onResize(param1:Event) : void
      {
         if(_container == null || _container.numChildren <= 0)
         {
            return;
         }
         _SafeStr_6880 = 2;
         _container.getChildAt(_container.numChildren - 1).center();
      }
      
      private static function onEnterFrame(param1:Event) : void
      {
         if(_container == null || _container.numChildren <= 0)
         {
            return;
         }
         if(_SafeStr_6880 > 0)
         {
            _SafeStr_6880 = _SafeStr_6880 - 1;
            if(_SafeStr_6880 == 0)
            {
               refresh();
            }
         }
      }
      
      public function get rootWindow() : _SafeCls_1728
      {
         return _SafeStr_5051;
      }
      
      public function get background() : _SafeCls_2133
      {
         return _background;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_background != null)
            {
               _background.dispose();
               _background = null;
            }
            if(_SafeStr_5051 != null)
            {
               _SafeStr_5051.dispose();
               _SafeStr_5051 = null;
            }
            refresh();
            if(_container != null && _container.numChildren == 0)
            {
               _container.visible = false;
            }
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4901 = "_-L1T"
 * @identifier _SafeStr_5051 = "_-g1h"
 * @identifier _SafeStr_6880 = "_-P2H"
 */
