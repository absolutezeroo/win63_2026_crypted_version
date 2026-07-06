package com.sulake.habbo.window.utils.floorplaneditor
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class FloorPlanPreviewer
   {
      
      public static var tile_preview_0:Class = _SafeCls_4454;
      
      public static var tile_preview_1:Class = _SafeCls_4455;
      
      public static var tile_preview_2:Class = _SafeCls_4456;
      
      public static var tile_preview_3:Class = _SafeCls_4457;
      
      public static var tile_preview_4:Class = _SafeCls_4458;
      
      public static var tile_preview_5:Class = _SafeCls_4459;
      
      public static var tile_preview_6:Class = _SafeCls_4460;
      
      public static var tile_preview_7:Class = _SafeCls_4461;
      
      public static var tile_preview_8:Class = _SafeCls_4462;
      
      public static var tile_preview_9:Class = _SafeCls_4463;
      
      public static var tile_preview_a:Class = _SafeCls_4464;
      
      public static var tile_preview_b:Class = _SafeCls_4465;
      
      public static var tile_preview_c:Class = _SafeCls_4466;
      
      public static var tile_preview_d:Class = _SafeCls_4467;
      
      public static var tile_preview_e:Class = _SafeCls_4468;
      
      public static var tile_preview_f:Class = _SafeCls_4470;
      
      public static var tile_preview_entry:Class = _SafeCls_4469;
      
      private var _bcFloorPlanEditor:BCFloorPlanEditor;
      
      private var _tileImages:Vector.<BitmapData>;
      
      private var _floorPlan:FloorPlanCache;
      
      public function FloorPlanPreviewer(param1:BCFloorPlanEditor)
      {
         super();
         _bcFloorPlanEditor = param1;
         _floorPlan = param1.floorPlanCache;
         _tileImages = new Vector.<BitmapData>(0);
         _tileImages.push(Bitmap(new tile_preview_0()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_1()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_2()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_3()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_4()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_5()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_6()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_7()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_8()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_9()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_a()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_b()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_c()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_d()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_e()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_f()).bitmapData);
         _tileImages.push(Bitmap(new tile_preview_entry()).bitmapData);
      }
      
      private static function getCanvasPoint(param1:int, param2:int, param3:int) : Point
      {
         return new Point(8 * (param1 - param2),4 * (param1 + param2) - 8 * param3);
      }
      
      public function updatePreview() : void
      {
         var _loc20_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc11_:Point = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc4_:int = 0;
         var _loc16_:int = 0;
         var _loc15_:Array = [];
         var _loc18_:int = 2147483647;
         var _loc17_:int = 2147483647;
         var _loc2_:int = -2147483648;
         var _loc1_:int = -2147483648;
         _loc22_ = 0;
         while(_loc22_ < _floorPlan.floorHeight)
         {
            _loc20_ = 0;
            while(_loc20_ < _floorPlan.floorWidth)
            {
               _loc23_ = _floorPlan.getHeightAt(_loc20_,_loc22_);
               if(_loc23_ >= 0)
               {
                  _loc11_ = getCanvasPoint(_loc20_,_loc22_,_loc23_);
                  _loc18_ = Math.min(_loc18_,_loc11_.x);
                  _loc17_ = Math.min(_loc17_,_loc11_.y);
                  _loc2_ = Math.max(_loc2_,_loc11_.x);
                  _loc1_ = Math.max(_loc1_,_loc11_.y);
                  _loc5_ = _floorPlan.getHeightAt(_loc20_ - 1,_loc22_ - 1);
                  _loc7_ = _floorPlan.getHeightAt(_loc20_,_loc22_ - 1);
                  _loc8_ = _floorPlan.getHeightAt(_loc20_ + 1,_loc22_ - 1);
                  _loc9_ = _floorPlan.getHeightAt(_loc20_ - 1,_loc22_);
                  _loc10_ = _floorPlan.getHeightAt(_loc20_ + 1,_loc22_);
                  _loc12_ = _floorPlan.getHeightAt(_loc20_ - 1,_loc22_ + 1);
                  _loc13_ = _floorPlan.getHeightAt(_loc20_,_loc22_ + 1);
                  _loc14_ = _floorPlan.getHeightAt(_loc20_ + 1,_loc22_ + 1);
                  _loc4_ = _loc23_ + 1;
                  _loc16_ = (_loc5_ == _loc4_ || _loc7_ == _loc4_ || _loc9_ == _loc4_ ? 1 : 0) | (_loc8_ == _loc4_ || _loc7_ == _loc4_ || _loc10_ == _loc4_ ? 2 : 0) | (_loc12_ == _loc4_ || _loc13_ == _loc4_ || _loc9_ == _loc4_ ? 4 : 0) | (_loc14_ == _loc4_ || _loc13_ == _loc4_ || _loc10_ == _loc4_ ? 8 : 0);
                  if(_loc16_ == 15)
                  {
                     _loc16_ = 0;
                  }
                  if(_floorPlan.isEntryPoint(_loc20_,_loc22_))
                  {
                     _loc16_ = _tileImages.length - 1;
                  }
                  _loc15_.push({
                     "point":_loc11_,
                     "type":_loc16_
                  });
               }
               _loc20_++;
            }
            _loc22_++;
         }
         var _loc21_:int = Math.min(_loc2_ - _loc18_ + 18,4095);
         var _loc24_:int = Math.min(_loc1_ - _loc17_ + 18,4095);
         var _loc19_:BitmapData = new BitmapData(_loc21_,_loc24_,false,4294967295);
         var _loc3_:Point = new Point(-_loc18_,-_loc17_);
         for each(var _loc6_ in _loc15_)
         {
            _loc19_.copyPixels(_tileImages[_loc6_.type],_tileImages[_loc6_.type].rect,_loc6_.point.add(_loc3_));
         }
         _bcFloorPlanEditor.updatePreviewBitmap(_loc19_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4454 = "tile_preview_0_png$a08c351216f6a9f5aa5f152e1540b2bd-1572461093"
 * @identifier _SafeCls_4455 = "tile_preview_1_png$ce022f3fdf7fbe1b5e41ae299121344c-1572324268"
 * @identifier _SafeCls_4456 = "tile_preview_2_png$6826c16c51e6120ea9283b89bfaf479a-1571154731"
 * @identifier _SafeCls_4457 = "tile_preview_3_png$791e384b30330ee3f8e0625328dcfed9-1582534826"
 * @identifier _SafeCls_4458 = "tile_preview_4_png$b15b9624bedc966555b6e650c5e0be57-1581365289"
 * @identifier _SafeCls_4459 = "tile_preview_5_png$cc3416e32f1400a9009b85231bcc3216-1585422768"
 * @identifier _SafeCls_4460 = "tile_preview_6_png$72cc3223a3bdf3ea4f91b024a549442b-1584220463"
 * @identifier _SafeCls_4461 = "tile_preview_7_png$2d2fac2dae0bbf865f7e7bfc6480fd5c-1578860206"
 * @identifier _SafeCls_4462 = "tile_preview_8_png$20398db1c4aafb886db73168a9c29c93-1577674285"
 * @identifier _SafeCls_4463 = "tile_preview_9_png$a6330bdd61d626ac05decaa44ed7b806-1577521044"
 * @identifier _SafeCls_4464 = "tile_preview_a_png$d237209af7e46fe024318032a91f9899-1087069180"
 * @identifier _SafeCls_4465 = "tile_preview_b_png$87483d3f1588f7a31936d55cfeb5a5f2-1090077563"
 * @identifier _SafeCls_4466 = "tile_preview_c_png$43a344608bd9a247d658efa03bbe6181-1089956090"
 * @identifier _SafeCls_4467 = "tile_preview_d_png$f5f824cb22792ed1933ab23a2b5a83ca-1088753785"
 * @identifier _SafeCls_4468 = "tile_preview_e_png$cf527c65bbc6b92dba14f4049f281920-1083390464"
 * @identifier _SafeCls_4469 = "tile_preview_entry_png$87032c8fa7efa211a8ba03a2f278ffd3-523812203"
 * @identifier _SafeCls_4470 = "tile_preview_f_png$a25700eaed1503e5a44b7776cea95644-1082204543"
 */
