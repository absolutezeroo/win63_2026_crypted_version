package _SafePkg_2901
{
   [SecureSWF(rename="false")]
   public class JsonPlaneDrawingData
   {
      
      private var _SafeStr_4713:Number;
      
      private var _SafeStr_6600:Vector.<JsonPoint> = new Vector.<JsonPoint>();
      
      private var _color:uint;
      
      private var _SafeStr_4893:Array = [];
      
      private var _SafeStr_9059:Boolean;
      
      private var _SafeStr_8627:Array = [];
      
      public function JsonPlaneDrawingData()
      {
         super();
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_4713 = param1;
      }
      
      public function get cornerPoints() : Vector.<JsonPoint>
      {
         return _SafeStr_6600;
      }
      
      public function addCornerPoint(param1:int, param2:int) : void
      {
         _SafeStr_6600.push(new JsonPoint(param1,param2));
      }
      
      public function get masks() : Array
      {
         return _SafeStr_4893;
      }
      
      public function addMask(param1:JsonMaskDrawingData) : void
      {
         _SafeStr_4893.push(param1);
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
      }
      
      public function get bottomAligned() : Boolean
      {
         return _SafeStr_9059;
      }
      
      public function setBottomAligned(param1:Boolean) : void
      {
         _SafeStr_9059 = param1;
      }
      
      public function get texCols() : Array
      {
         return _SafeStr_8627;
      }
      
      public function addTexCol(param1:JsonTextureColumnData) : void
      {
         _SafeStr_8627.push(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2901 = "_-jO"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_4893 = "_-F2P"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_8627 = "_-S2S"
 * @identifier _SafeStr_9059 = "_-W"
 */
