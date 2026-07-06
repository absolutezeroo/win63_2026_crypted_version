package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.utils.ITextFieldContainer;
   import com.sulake.core.window.utils._SafeCls_3527;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class TextSkinRenderer extends SkinRenderer
   {
      
      private static const _SafeStr_6525:ColorTransform = new ColorTransform(0,0,0,1,255,255,255,0);
      
      protected var _SafeStr_4621:Matrix;
      
      public function TextSkinRenderer(param1:String)
      {
         super(param1);
         _SafeStr_4621 = new Matrix();
      }
      
      override public function parse(param1:_SafeCls_1742, param2:XMLList, param3:_SafeCls_76) : void
      {
         var _loc4_:String = param1.content.toString();
         _SafeCls_3527.setStyles(_SafeCls_3527.parseCSS(_loc4_));
      }
      
      override public function draw(param1:_SafeCls_1728, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void
      {
         var _loc7_:ITextFieldContainer = null;
         var _loc9_:Object = null;
         var _loc11_:ColorTransform = null;
         if(param2 != null)
         {
            _loc7_ = ITextFieldContainer(param1);
            var _loc10_:ITextWindow = ITextWindow(param1);
            var _loc6_:String = _loc10_.autoSize;
            var _loc8_:TextField = _loc7_.textField;
            _SafeStr_4621.tx = _loc7_.margins.left;
            _SafeStr_4621.ty = _loc7_.margins.top;
            if(_loc6_ == "right")
            {
               _SafeStr_4621.tx = Math.floor(param1.width - _loc8_.width - _loc7_.margins.right);
            }
            else if(_loc6_ == "center")
            {
               _SafeStr_4621.tx = Math.floor(param1.width / 2 - _loc8_.width / 2);
            }
            if((_loc10_.etchingColor & 0xFF000000) != 0)
            {
               _SafeStr_6525.redOffset = _loc10_.etchingColor >> 16 & 0xFF;
               _SafeStr_6525.greenOffset = _loc10_.etchingColor >> 8 & 0xFF;
               _SafeStr_6525.blueOffset = _loc10_.etchingColor & 0xFF;
               _SafeStr_6525.alphaMultiplier = (_loc10_.etchingColor >> 24 & 0xFF) / 255;
               _loc9_ = ETCHING_POSITION[_loc10_.etchingPosition];
               if(_loc9_ != null)
               {
                  _SafeStr_4621.tx += _loc9_.x;
                  _SafeStr_4621.ty += _loc9_.y;
                  param2.draw(_loc8_,_SafeStr_4621,_SafeStr_6525,null,null,false);
                  _SafeStr_4621.tx -= _loc9_.x;
                  _SafeStr_4621.ty -= _loc9_.y;
               }
            }
            if(param1.dynamicStyleColor)
            {
               _loc11_ = param1.dynamicStyleColor;
            }
            param2.draw(_loc8_,_SafeStr_4621,_loc11_,null,null,false);
         }
      }
      
      override public function isStateDrawable(param1:uint) : Boolean
      {
         return param1 == 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_3527 = "_-W1O"
 * @identifier _SafeStr_4621 = "_-j1l"
 * @identifier _SafeStr_6525 = "_-L2H"
 */
