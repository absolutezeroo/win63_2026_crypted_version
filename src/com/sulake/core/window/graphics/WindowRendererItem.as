package com.sulake.core.window.graphics
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils.profiler.tracking.TrackedBitmapData;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.graphics.renderer.ISkinRenderer;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class WindowRendererItem implements _SafeCls_47
   {
      
      protected static const RENDER_TYPE_NULL:uint = 0;
      
      protected static const RENDER_TYPE_SKIN:uint = 1;
      
      protected static const RENDER_TYPE_FILL:uint = 2;
      
      protected static const MATRIX:Matrix = new Matrix();
      
      protected static const COLOR_TRANSFORM:ColorTransform = new ColorTransform();
      
      protected var _SafeStr_4797:TrackedBitmapData;
      
      protected var _SafeStr_5462:ISkinContainer;
      
      protected var _disposed:Boolean;
      
      protected var _refresh:Boolean;
      
      protected var _SafeStr_7290:uint;
      
      protected var _SafeStr_6163:uint;
      
      public function WindowRendererItem(param1:ISkinContainer)
      {
         super();
         _disposed = false;
         _SafeStr_5462 = param1;
         _SafeStr_7290 = 4294967295;
         _SafeStr_6163 = 0;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get buffer() : BitmapData
      {
         return _SafeStr_4797;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _SafeStr_5462 = null;
            if(_SafeStr_4797 != null)
            {
               _SafeStr_4797.dispose();
               _SafeStr_4797 = null;
            }
         }
      }
      
      public function purge() : void
      {
      }
      
      public function render(param1:_SafeCls_1728, param2:Point, param3:Rectangle, param4:Rectangle, param5:BitmapData) : BitmapData
      {
         var _loc13_:Boolean = false;
         var _loc6_:BitmapData = null;
         var _loc11_:String = null;
         var _loc15_:uint = param1.background ? 2 : 0;
         var _loc7_:ISkinRenderer = _SafeStr_5462.getSkinRendererByTypeAndStyle(param1.type,param1.style);
         if(_loc7_ != null)
         {
            if(_loc7_.isStateDrawable(_SafeStr_6163))
            {
               _loc15_ = 1;
            }
         }
         var _loc12_:int = Math.max(param1.renderingWidth,1);
         var _loc8_:int = Math.max(param1.renderingHeight,1);
         var _loc9_:Boolean = true;
         if(_loc15_ != 0)
         {
            if(!_SafeStr_4797 || _SafeStr_4797.width != _loc12_ || _SafeStr_4797.height != _loc8_)
            {
               if(_SafeStr_4797)
               {
                  _SafeStr_4797.dispose();
               }
               _SafeStr_4797 = new TrackedBitmapData(this,_loc12_,_loc8_,true,param1.color);
               _refresh = true;
               _loc9_ = false;
            }
         }
         var _loc16_:IGraphicContext = IGraphicContextHost(param1).getGraphicContext(false);
         if(_loc16_)
         {
            if(!_loc16_.visible)
            {
               _loc16_.visible = true;
            }
            _loc13_ = param1.testParamFlag(1073741824);
            _loc6_ = _loc16_.setDrawRegion(param1.renderingRectangle,!param1.testParamFlag(16),_loc13_ ? param4 : null);
            if(_loc6_)
            {
               param5 = _loc6_;
               _refresh = true;
            }
         }
         var _loc10_:Boolean = !param1.testParamFlag(16);
         if(_loc15_ != 0)
         {
            if(param5 != null)
            {
               param5.lock();
               if(_loc15_ == 1)
               {
                  if(_refresh)
                  {
                     if(_loc10_)
                     {
                        param5.fillRect(param3,0);
                     }
                     _refresh = false;
                     if(_loc9_)
                     {
                        _SafeStr_4797.fillRect(_SafeStr_4797.rect,param1.color);
                     }
                     _loc7_.draw(param1,_SafeStr_4797,_SafeStr_4797.rect,_SafeStr_6163,false);
                  }
                  _loc11_ = "normal";
                  if(param1.tags != null)
                  {
                     for each(var _loc14_ in param1.tags)
                     {
                        if(_loc14_.indexOf("BLEND_") == 0)
                        {
                           _loc11_ = _loc14_.substring(6).toLowerCase();
                        }
                     }
                  }
                  if((param1.blend < 1 || _loc11_ != "normal") && !_loc10_)
                  {
                     MATRIX.tx = param2.x - param3.x;
                     MATRIX.ty = param2.y - param3.y;
                     COLOR_TRANSFORM.alphaMultiplier = param1.blend;
                     param3.offset(MATRIX.tx,MATRIX.ty);
                     param5.draw(_SafeStr_4797,MATRIX,COLOR_TRANSFORM,_loc11_,param3,false);
                     param3.offset(-MATRIX.tx,-MATRIX.ty);
                  }
                  else
                  {
                     param5.copyPixels(_SafeStr_4797,param3,param2,null,null,true);
                  }
               }
               else if(_loc15_ == 2)
               {
                  if(!_loc10_)
                  {
                     _SafeStr_4797.fillRect(_SafeStr_4797.rect,param1.color);
                     param5.copyPixels(_SafeStr_4797,param3,param2,null,null,true);
                  }
                  else
                  {
                     param5.fillRect(new Rectangle(param2.x,param2.y,param3.width,param3.height),param1.color);
                     _loc16_.blend = param1.blend;
                  }
               }
               param5.unlock();
            }
         }
         else
         {
            if(_loc10_ && param5 != null)
            {
               param5.fillRect(param3,0);
            }
            _refresh = false;
         }
         _SafeStr_7290 = _SafeStr_6163;
         return param5;
      }
      
      public function testForStateChange(param1:_SafeCls_1728) : Boolean
      {
         return _SafeStr_5462.getTheActualState(param1.type,param1.style,param1.state) != _SafeStr_7290;
      }
      
      public function needsRedraw(param1:_SafeCls_1728) : Boolean
      {
         return _refresh || testForStateChange(param1);
      }
      
      public function invalidate(param1:_SafeCls_1728, param2:uint) : Boolean
      {
         var _loc4_:IGraphicContext = null;
         var _loc3_:Boolean = false;
         switch(param2)
         {
            case 1:
               _refresh = true;
               _loc3_ = true;
               break;
            case 2:
               _refresh = true;
               _loc3_ = true;
               break;
            case 4:
               if(param1.testParamFlag(16))
               {
                  _loc3_ = true;
                  break;
               }
               _loc4_ = IGraphicContextHost(param1).getGraphicContext(true);
               _loc4_.setDrawRegion(param1.renderingRectangle,false,null);
               if(!_loc4_.visible)
               {
                  _loc3_ = true;
               }
               break;
            case 8:
               _SafeStr_6163 = _SafeStr_5462.getTheActualState(param1.type,param1.style,param1.state);
               if(_SafeStr_6163 != _SafeStr_7290)
               {
                  _refresh = true;
                  _loc3_ = true;
               }
               break;
            case 16:
               if(param1.testParamFlag(16))
               {
                  _refresh = true;
                  _loc3_ = true;
                  break;
               }
               IGraphicContextHost(param1).getGraphicContext(true).blend = param1.blend;
               break;
            case 32:
               _loc3_ = true;
         }
         return _loc3_;
      }
      
      private function drawRect(param1:BitmapData, param2:Rectangle, param3:uint) : void
      {
         var _loc4_:int = 0;
         _loc4_ = param2.left;
         while(_loc4_ < param2.right)
         {
            param1.setPixel32(_loc4_,param2.top,param3);
            param1.setPixel32(_loc4_,param2.bottom - 1,param3);
            _loc4_++;
         }
         _loc4_ = param2.top;
         while(_loc4_ < param2.bottom)
         {
            param1.setPixel32(param2.left,_loc4_,param3);
            param1.setPixel32(param2.right - 1,_loc4_,param3);
            _loc4_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4797 = "_-ZL"
 * @identifier _SafeStr_5462 = "_-Q2S"
 * @identifier _SafeStr_6163 = "_-w1p"
 * @identifier _SafeStr_7290 = "_-I2I"
 */
