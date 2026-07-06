package com.sulake.habbo.avatar.common
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1987;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_1839;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_2950;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class AvatarEditorGridPartItem implements _SafeCls_67
   {
      
      private static var _downloadIcon:BitmapData;
      
      private static var DRAW_ORDER:Array = [];
      
      DRAW_ORDER.push("li");
      DRAW_ORDER.push("lh");
      DRAW_ORDER.push("ls");
      DRAW_ORDER.push("lc");
      DRAW_ORDER.push("mcl");
      DRAW_ORDER.push("ptl");
      DRAW_ORDER.push("bd");
      DRAW_ORDER.push("sh");
      DRAW_ORDER.push("lg");
      DRAW_ORDER.push("ch");
      DRAW_ORDER.push("ca");
      DRAW_ORDER.push("cc");
      DRAW_ORDER.push("cp");
      DRAW_ORDER.push("mc");
      DRAW_ORDER.push("pt");
      DRAW_ORDER.push("wa");
      DRAW_ORDER.push("rh");
      DRAW_ORDER.push("rs");
      DRAW_ORDER.push("rc");
      DRAW_ORDER.push("mcr");
      DRAW_ORDER.push("ptr");
      DRAW_ORDER.push("hd");
      DRAW_ORDER.push("fc");
      DRAW_ORDER.push("ey");
      DRAW_ORDER.push("hr");
      DRAW_ORDER.push("hrb");
      DRAW_ORDER.push("fa");
      DRAW_ORDER.push("ea");
      DRAW_ORDER.push("ha");
      DRAW_ORDER.push("he");
      DRAW_ORDER.push("ri");
      
      private var _SafeStr_4570:_SafeCls_2660;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _SafeStr_5841:_SafeCls_1839;
      
      private var _colors:Array;
      
      private var _useColors:Boolean;
      
      private var _SafeStr_7496:Boolean = false;
      
      private var _SafeStr_5528:BitmapData;
      
      private var _SafeStr_5235:Rectangle;
      
      private var _SafeStr_8703:int = 0;
      
      private var _SafeStr_5322:_SafeCls_581;
      
      private var _SafeStr_5769:Boolean;
      
      private var _isDisabledForWearing:Boolean;
      
      private const THUMB_DIRECTIONS:Array;
      
      public function AvatarEditorGridPartItem(param1:_SafeCls_1828, param2:_SafeCls_2660, param3:_SafeCls_1839, param4:Array, param5:Boolean = true, param6:Boolean = false)
      {
         var _loc7_:* = null;
         var _loc8_:Array = null;
         THUMB_DIRECTIONS = [2,6,0,4,3,1];
         super();
         _SafeStr_4570 = param2;
         _SafeStr_5841 = param3;
         _window = param1;
         _SafeStr_5584 = _window.findChildByTag("BG_COLOR");
         _colors = param4;
         _useColors = param5;
         _isDisabledForWearing = param6;
         if(param3 == null)
         {
            _SafeStr_5528 = new BitmapData(1,1,true,16777215);
         }
         if(param3 != null)
         {
            _loc8_ = param3.parts;
            for each(_loc7_ in _loc8_)
            {
               _SafeStr_8703 = Math.max(_SafeStr_8703,_loc7_.colorLayerIndex);
            }
         }
         _SafeStr_5322 = _SafeStr_4570.controller.manager.avatarRenderManager;
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMousetOut);
         updateThumbVisualization();
      }
      
      private function onMousetOut(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_7496)
         {
            _SafeStr_5584.visible = false;
         }
         _SafeStr_5584.blend = 1;
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_7496)
         {
            _SafeStr_5584.visible = true;
            _SafeStr_5584.blend = 0.5;
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_4570 = null;
         _SafeStr_5841 = null;
         if(_window != null)
         {
            if(!_window.disposed)
            {
               _window.dispose();
            }
         }
         _window = null;
         if(_SafeStr_5528)
         {
            _SafeStr_5528.dispose();
         }
         _SafeStr_5528 = null;
         _SafeStr_5769 = true;
         _downloadIcon = null;
         _SafeStr_5584 = null;
         _SafeStr_5235 = null;
         _SafeStr_5322 = null;
         _SafeStr_5769 = true;
         _colors = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_7496;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_7496 = param1;
         updateThumbVisualization();
      }
      
      public function get id() : int
      {
         if(_SafeStr_5841 == null)
         {
            return -1;
         }
         return _SafeStr_5841.id;
      }
      
      public function get colorLayerCount() : int
      {
         return _SafeStr_8703;
      }
      
      public function update() : void
      {
         updateThumbVisualization();
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_5528 = param1;
         updateThumbVisualization();
      }
      
      public function get partSet() : _SafeCls_1839
      {
         return _SafeStr_5841;
      }
      
      public function set colors(param1:Array) : void
      {
         _colors = param1;
         updateThumbVisualization();
      }
      
      private function updateThumbVisualization() : void
      {
         var _loc1_:BitmapData = null;
         var _loc3_:BitmapData = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc5_:_SafeCls_2133 = _window.findChildByName("bitmap") as _SafeCls_2133;
         if(_loc5_)
         {
            if(_SafeStr_5528 != null && !_useColors)
            {
               _loc1_ = _SafeStr_5528;
            }
            else
            {
               _loc1_ = renderThumb();
               if(!_loc1_)
               {
                  return;
               }
            }
            _loc3_ = _loc5_.bitmap ? _loc5_.bitmap : new BitmapData(_loc5_.width,_loc5_.height);
            _loc3_.fillRect(_loc3_.rect,16777215);
            _loc4_ = (_loc3_.width - _loc1_.width) / 2;
            _loc6_ = (_loc3_.height - _loc1_.height) / 2;
            _loc3_.copyPixels(_loc1_,_loc1_.rect,new Point(_loc4_,_loc6_),null,null,true);
            _loc5_.bitmap = _loc3_;
         }
         var _loc7_:_SafeCls_1728 = _window.findChildByTag("CLUB_ICON");
         var _loc2_:IStaticBitmapWrapperWindow = _window.findChildByTag("SELLABLE_ICON") as IStaticBitmapWrapperWindow;
         if(_SafeStr_5841)
         {
            _loc7_.visible = _SafeStr_5841.clubLevel > 0;
            _loc2_.visible = _SafeStr_5841.isSellable;
         }
         else
         {
            _loc7_.visible = false;
            _loc2_.visible = false;
         }
         if(_isDisabledForWearing)
         {
            setAlpha(_loc3_,0.2);
         }
         if(_SafeStr_5584 == null)
         {
            return;
         }
         _SafeStr_5584.visible = _SafeStr_7496;
         _SafeStr_5584.blend = 1;
         _window.invalidate();
      }
      
      private function analyzePartLayers() : Boolean
      {
         var _loc4_:* = null;
         var _loc6_:String = null;
         var _loc7_:BitmapDataAsset = null;
         var _loc3_:BitmapData = null;
         if(_SafeStr_4570 == null)
         {
            _SafeStr_5235 = null;
            return false;
         }
         if(!partSet || !partSet.parts || partSet.parts.length == 0)
         {
            _SafeStr_5235 = null;
            return false;
         }
         if(!_SafeStr_5322)
         {
            return false;
         }
         var _loc2_:_SafeCls_1987 = _SafeStr_5322.createFigureContainer(partSet.type + "-" + partSet.id);
         if(!_SafeStr_5322.isFigureReady(_loc2_))
         {
            _SafeStr_5322.downloadFigure(_loc2_,this);
            return false;
         }
         var _loc8_:int = 0;
         var _loc5_:Boolean = false;
         var _loc1_:Rectangle = new Rectangle();
         for each(_loc4_ in partSet.parts)
         {
            if(_loc5_)
            {
               _loc6_ = "h_std_" + _loc4_.type + "_" + _loc4_.id + "_" + THUMB_DIRECTIONS[_loc8_] + "_" + "0";
               _loc7_ = _SafeStr_5322.getAssetByName(_loc6_) as BitmapDataAsset;
            }
            else
            {
               _loc8_ = 0;
               while(!_loc5_ && _loc8_ < THUMB_DIRECTIONS.length)
               {
                  _loc6_ = "h_std_" + _loc4_.type + "_" + _loc4_.id + "_" + THUMB_DIRECTIONS[_loc8_] + "_" + "0";
                  _loc7_ = _SafeStr_5322.getAssetByName(_loc6_) as BitmapDataAsset;
                  if(_loc7_ && _loc7_.content)
                  {
                     _loc5_ = true;
                  }
                  else
                  {
                     _loc8_++;
                  }
               }
            }
            if(_loc7_ && _loc7_.content)
            {
               _loc3_ = _loc7_.content as BitmapData;
               _loc1_ = _loc1_.union(new Rectangle(-1 * _loc7_.offset.x,-1 * _loc7_.offset.y,_loc7_.rectangle.width,_loc7_.rectangle.height));
            }
         }
         if(_loc1_ && _loc1_.width > 0)
         {
            _SafeStr_5235 = _loc1_;
            return true;
         }
         return false;
      }
      
      private function renderThumb() : BitmapData
      {
         var _loc11_:_SafeCls_1742 = null;
         var _loc4_:BitmapData = null;
         var _loc3_:* = null;
         var _loc10_:String = null;
         var _loc12_:BitmapDataAsset = null;
         var _loc1_:BitmapData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:ColorTransform = null;
         var _loc2_:IPartColor = null;
         var _loc6_:Rectangle = null;
         if(partSet == null)
         {
            return null;
         }
         if(_SafeStr_4570 == null)
         {
            return null;
         }
         if(_SafeStr_5235 == null)
         {
            if(!analyzePartLayers())
            {
               if(!_downloadIcon)
               {
                  _loc11_ = _SafeStr_4570.controller.manager.windowManager.assets.getAssetByName("avatar_editor_avatar_editor_download_icon");
                  _downloadIcon = _loc11_.content as BitmapData;
               }
               return _downloadIcon;
            }
         }
         if(!_SafeStr_5322)
         {
            return null;
         }
         _loc4_ = new BitmapData(_SafeStr_5235.width,_SafeStr_5235.height,true,16777215);
         var _loc5_:int = 0;
         var _loc9_:Boolean = false;
         var _loc14_:Array = partSet.parts.concat().sort(sortByDrawOrder);
         for each(_loc3_ in _loc14_)
         {
            _loc12_ = null;
            if(_loc9_)
            {
               _loc10_ = "h_std_" + _loc3_.type + "_" + _loc3_.id + "_" + THUMB_DIRECTIONS[_loc5_] + "_" + "0";
               _loc12_ = _SafeStr_5322.getAssetByName(_loc10_) as BitmapDataAsset;
            }
            else
            {
               _loc5_ = 0;
               while(!_loc9_ && _loc5_ < THUMB_DIRECTIONS.length)
               {
                  _loc10_ = "h_std_" + _loc3_.type + "_" + _loc3_.id + "_" + THUMB_DIRECTIONS[_loc5_] + "_" + "0";
                  _loc12_ = _SafeStr_5322.getAssetByName(_loc10_) as BitmapDataAsset;
                  if(_loc12_ && _loc12_.content)
                  {
                     _loc9_ = true;
                  }
                  else
                  {
                     _loc5_++;
                  }
               }
            }
            if(_loc12_)
            {
               _loc1_ = BitmapData(_loc12_.content);
               _loc7_ = -1 * _loc12_.offset.x - _SafeStr_5235.x;
               _loc8_ = -1 * _loc12_.offset.y - _SafeStr_5235.y;
               _loc13_ = null;
               if(_useColors && _loc3_.colorLayerIndex > 0)
               {
                  _loc2_ = _colors[_loc3_.colorLayerIndex - 1];
                  if(_loc2_ != null)
                  {
                     _loc13_ = _loc2_.colorTransform;
                  }
               }
               if(_loc13_)
               {
                  _loc6_ = new Rectangle(_loc7_,_loc8_,_loc12_.rectangle.width,_loc12_.rectangle.height);
                  _loc4_.draw(_loc12_.content as BitmapData,new Matrix(1,0,0,1,-_loc12_.rectangle.x + _loc7_,-_loc12_.rectangle.y + _loc8_),_loc13_,null,_loc6_);
               }
               else
               {
                  _loc4_.copyPixels(_loc1_,_loc12_.rectangle,new Point(_loc7_,_loc8_),null,null,true);
               }
            }
         }
         return _loc4_;
      }
      
      private function setAlpha(param1:BitmapData, param2:Number) : BitmapData
      {
         var _loc3_:Rectangle = new Rectangle(0,0,param1.width,param1.height);
         var _loc4_:ColorTransform = new ColorTransform();
         _loc4_.alphaMultiplier = param2;
         param1.colorTransform(_loc3_,_loc4_);
         return param1;
      }
      
      private function sortByDrawOrder(param1:_SafeCls_2950, param2:_SafeCls_2950) : Number
      {
         var _loc3_:Number = DRAW_ORDER.indexOf(param1.type);
         var _loc4_:Number = DRAW_ORDER.indexOf(param2.type);
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(param1.index < param2.index)
         {
            return -1;
         }
         if(param1.index > param2.index)
         {
            return 1;
         }
         return 0;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(!analyzePartLayers())
         {
            return;
         }
         updateThumbVisualization();
      }
      
      public function get isDisabledForWearing() : Boolean
      {
         return _isDisabledForWearing;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1839 = "_-Y2Y"
 * @identifier _SafeCls_1987 = "_-OK"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_2950 = "_-x1X"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5235 = "_-d1s"
 * @identifier _SafeStr_5322 = "_-NY"
 * @identifier _SafeStr_5528 = "_-a3"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5841 = "_-61J"
 * @identifier _SafeStr_7496 = "_-Sx"
 * @identifier _SafeStr_8703 = "_-H2k"
 */
