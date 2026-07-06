package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.enum.PivotPoint;
   import com.sulake.core.window.theme._SafeCls_2733;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_1989;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapDataController extends WindowController implements _SafeCls_1989
   {
      
      protected var _bitmapData:BitmapData;
      
      protected var _SafeStr_6244:uint;
      
      protected var _SafeStr_6435:Boolean;
      
      protected var _SafeStr_6235:Boolean;
      
      protected var _SafeStr_5904:Number;
      
      protected var _SafeStr_6039:Number;
      
      protected var _SafeStr_7334:Boolean;
      
      protected var _etchingColor:uint;
      
      protected var _etchingPoint:Point = new Point(0,-1);
      
      protected var _SafeStr_8142:Boolean;
      
      protected var _SafeStr_6419:Boolean;
      
      protected var _SafeStr_6190:Boolean;
      
      private var _SafeStr_6168:Boolean;
      
      private var _SafeStr_6288:Boolean;
      
      private var _SafeStr_4756:Number;
      
      public function BitmapDataController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         var _loc12_:_SafeCls_2733 = param5.getWindowFactory().getThemeManager().getPropertyDefaults(param3);
         _SafeStr_6244 = PivotPoint.pivotFromName(String(_loc12_._SafeStr_4547("pivot_point").value));
         _SafeStr_6435 = Boolean(_loc12_._SafeStr_4547("stretched_x").value);
         _SafeStr_6235 = Boolean(_loc12_._SafeStr_4547("stretched_y").value);
         _SafeStr_5904 = Number(_loc12_._SafeStr_4547("zoom_x").value);
         _SafeStr_6039 = Number(_loc12_._SafeStr_4547("zoom_y").value);
         _SafeStr_6168 = Boolean(_loc12_._SafeStr_4547("wrap_x").value);
         _SafeStr_6288 = Boolean(_loc12_._SafeStr_4547("wrap_y").value);
         _SafeStr_6419 = Boolean(_loc12_._SafeStr_4547("flip_x").value);
         _SafeStr_6190 = Boolean(_loc12_._SafeStr_4547("flip_y").value);
         _SafeStr_4756 = Number(_loc12_._SafeStr_4547("rotation").value);
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function dispose() : void
      {
         _bitmapData = null;
         super.dispose();
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
      
      public function get pivotPoint() : uint
      {
         return _SafeStr_6244;
      }
      
      public function set pivotPoint(param1:uint) : void
      {
         _SafeStr_6244 = param1;
      }
      
      public function get stretchedX() : Boolean
      {
         return _SafeStr_6435;
      }
      
      public function set stretchedX(param1:Boolean) : void
      {
         _SafeStr_6435 = param1;
      }
      
      public function get stretchedY() : Boolean
      {
         return _SafeStr_6235;
      }
      
      public function set stretchedY(param1:Boolean) : void
      {
         _SafeStr_6235 = param1;
      }
      
      public function get zoomX() : Number
      {
         return _SafeStr_5904;
      }
      
      public function set zoomX(param1:Number) : void
      {
         _SafeStr_5904 = param1;
         fitSize();
      }
      
      public function get zoomY() : Number
      {
         return _SafeStr_6039;
      }
      
      public function set zoomY(param1:Number) : void
      {
         _SafeStr_6039 = param1;
         fitSize();
      }
      
      public function get greyscale() : Boolean
      {
         return _SafeStr_7334;
      }
      
      public function set greyscale(param1:Boolean) : void
      {
         _SafeStr_7334 = param1;
      }
      
      public function get etchingColor() : uint
      {
         return _etchingColor;
      }
      
      public function set etchingColor(param1:uint) : void
      {
         _etchingColor = param1;
      }
      
      public function get fitSizeToContents() : Boolean
      {
         return _SafeStr_8142;
      }
      
      public function set fitSizeToContents(param1:Boolean) : void
      {
         _SafeStr_8142 = param1;
         fitSize();
      }
      
      override public function get etchingPoint() : Point
      {
         return _etchingPoint;
      }
      
      override public function set etching(param1:Array) : void
      {
         etchingColor = param1[0];
         _etchingPoint = new Point(param1[1],param1[2]);
      }
      
      public function get wrapX() : Boolean
      {
         return _SafeStr_6168;
      }
      
      public function set wrapX(param1:Boolean) : void
      {
         _SafeStr_6168 = param1;
      }
      
      public function get wrapY() : Boolean
      {
         return _SafeStr_6288;
      }
      
      public function set wrapY(param1:Boolean) : void
      {
         _SafeStr_6288 = param1;
      }
      
      public function get flipX() : Boolean
      {
         return _SafeStr_6419;
      }
      
      public function set flipX(param1:Boolean) : void
      {
         _SafeStr_6419 = param1;
      }
      
      public function get flipY() : Boolean
      {
         return _SafeStr_6190;
      }
      
      public function set flipY(param1:Boolean) : void
      {
         _SafeStr_6190 = param1;
      }
      
      public function get rotation() : Number
      {
         return _SafeStr_4756;
      }
      
      public function set rotation(param1:Number) : void
      {
         _SafeStr_4756 = param1;
      }
      
      protected function fitSize() : void
      {
         if(_SafeStr_8142 && _bitmapData != null)
         {
            width = Math.abs(_bitmapData.width * _SafeStr_5904);
            height = Math.abs(_bitmapData.height * _SafeStr_6039);
         }
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("pivot_point",PivotPoint.PIVOT_NAMES[_SafeStr_6244]));
         _loc1_.push(createProperty("stretched_x",_SafeStr_6435));
         _loc1_.push(createProperty("stretched_y",_SafeStr_6235));
         _loc1_.push(createProperty("wrap_x",_SafeStr_6168));
         _loc1_.push(createProperty("wrap_y",_SafeStr_6288));
         _loc1_.push(createProperty("flip_x",_SafeStr_6419));
         _loc1_.push(createProperty("flip_y",_SafeStr_6190));
         _loc1_.push(createProperty("zoom_x",_SafeStr_5904));
         _loc1_.push(createProperty("zoom_y",_SafeStr_6039));
         _loc1_.push(createProperty("greyscale",_SafeStr_7334));
         _loc1_.push(createProperty("etching_color",_etchingColor));
         _loc1_.push(createProperty("fit_size_to_contents",_SafeStr_8142));
         _loc1_.push(createProperty("rotation",_SafeStr_4756));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "pivot_point":
                  _SafeStr_6244 = PivotPoint.pivotFromName(String(_loc2_.value));
                  break;
               case "stretched_x":
                  _SafeStr_6435 = Boolean(_loc2_.value);
                  break;
               case "stretched_y":
                  _SafeStr_6235 = Boolean(_loc2_.value);
                  break;
               case "zoom_x":
                  _SafeStr_5904 = Number(_loc2_.value);
                  break;
               case "zoom_y":
                  _SafeStr_6039 = Number(_loc2_.value);
                  break;
               case "wrap_x":
                  _SafeStr_6168 = Boolean(_loc2_.value);
                  break;
               case "wrap_y":
                  _SafeStr_6288 = Boolean(_loc2_.value);
                  break;
               case "flip_x":
                  _SafeStr_6419 = Boolean(_loc2_.value);
                  break;
               case "flip_y":
                  _SafeStr_6190 = Boolean(_loc2_.value);
                  break;
               case "greyscale":
                  _SafeStr_7334 = Boolean(_loc2_.value);
                  break;
               case "etching_color":
                  _etchingColor = uint(_loc2_.value);
                  break;
               case "fit_size_to_contents":
                  fitSizeToContents = _loc2_.value as Boolean;
                  break;
               case "rotation":
                  _SafeStr_4756 = Number(_loc2_.value);
            }
         }
         super.properties = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1989 = "_-01T"
 * @identifier _SafeCls_2733 = "_-Mo"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4756 = "_-s1L"
 * @identifier _SafeStr_5904 = "_-F2"
 * @identifier _SafeStr_6039 = "_-a2H"
 * @identifier _SafeStr_6168 = "_-ur"
 * @identifier _SafeStr_6190 = "_-G2n"
 * @identifier _SafeStr_6235 = "_-ml"
 * @identifier _SafeStr_6244 = "_-2Z"
 * @identifier _SafeStr_6288 = "_-DH"
 * @identifier _SafeStr_6419 = "_-O1M"
 * @identifier _SafeStr_6435 = "_-92G"
 * @identifier _SafeStr_7334 = "_-T2u"
 * @identifier _SafeStr_8142 = "_-G1Z"
 */
