package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3962 implements IMessageParser
   {
      
      private var _text:String = "";
      
      private var _SafeStr_5612:Array = [];
      
      private var _width:int = 0;
      
      private var _SafeStr_4970:int = 0;
      
      private var _SafeStr_4751:Number = 0;
      
      private var _fixedWallsHeight:int = -1;
      
      private var _SafeStr_7039:Vector.<AreaHideMessageData>;
      
      private var _SafeStr_8885:int;
      
      private var _SafeStr_9140:int;
      
      private var _SafeStr_9872:Number;
      
      public function _SafeCls_3962()
      {
         super();
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function get fixedWallsHeight() : int
      {
         return _fixedWallsHeight;
      }
      
      public function get scale() : Number
      {
         return _SafeStr_4751;
      }
      
      public function getTileHeight(param1:int, param2:int) : int
      {
         if(param1 < 0 || param1 >= width || param2 < 0 || param2 >= height)
         {
            return -110;
         }
         var _loc3_:Array = _SafeStr_5612[param2] as Array;
         return _loc3_[param1];
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5612 = [];
         _width = 0;
         _SafeStr_4970 = 0;
         _text = "";
         _fixedWallsHeight = -1;
         _SafeStr_7039 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc8_:String = null;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         var _loc9_:Boolean = param1.readBoolean();
         _fixedWallsHeight = param1.readInteger();
         _text = param1.readString();
         var _loc6_:Array = _text.split("\r");
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Array = null;
         var _loc12_:int = int(_loc6_.length);
         if(_loc12_ > 0 && _loc6_[_loc12_ - 1] == "")
         {
            _loc12_ -= 1;
         }
         var _loc7_:int = 0;
         var _loc10_:String = null;
         _loc4_ = 0;
         while(_loc4_ < _loc12_)
         {
            _loc10_ = _loc6_[_loc4_] as String;
            if(_loc10_.length > _loc7_)
            {
               _loc7_ = _loc10_.length;
            }
            _loc4_++;
         }
         _SafeStr_5612 = [];
         _loc4_ = 0;
         while(_loc4_ < _loc12_)
         {
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < _loc7_)
            {
               _loc2_.push(-110);
               _loc3_++;
            }
            _SafeStr_5612.push(_loc2_);
            _loc4_++;
         }
         _width = _loc7_;
         _SafeStr_4970 = _loc12_;
         _loc4_ = 0;
         while(_loc4_ < _loc12_)
         {
            _loc2_ = _SafeStr_5612[_loc4_] as Array;
            _loc10_ = _loc6_[_loc4_] as String;
            if(_loc10_.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc10_.length)
               {
                  _loc8_ = _loc10_.charAt(_loc3_);
                  if(_loc8_ != "x" && _loc8_ != "X")
                  {
                     _loc11_ = parseInt(_loc8_,36);
                  }
                  else
                  {
                     _loc11_ = -110;
                  }
                  _loc2_[_loc3_] = _loc11_;
                  _loc3_++;
               }
            }
            _loc4_++;
         }
         _SafeStr_4751 = _loc9_ ? 32 : 64;
         _SafeStr_7039 = new Vector.<AreaHideMessageData>();
         var _loc13_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc13_)
         {
            _SafeStr_7039.push(new AreaHideMessageData(param1));
            _loc5_++;
         }
         _SafeStr_8885 = param1.readInteger();
         _SafeStr_9140 = param1.readInteger();
         _SafeStr_9872 = param1.readFloat();
         return true;
      }
      
      public function get areaHideData() : Vector.<AreaHideMessageData>
      {
         return _SafeStr_7039;
      }
      
      public function get cameraInitX() : int
      {
         return _SafeStr_8885;
      }
      
      public function get cameraInitY() : int
      {
         return _SafeStr_9140;
      }
      
      public function get cameraInitZ() : Number
      {
         return _SafeStr_9872;
      }
      
      public function get text() : String
      {
         return _text;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3962 = "_-tW"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5612 = "_-p0"
 * @identifier _SafeStr_7039 = "_-22s"
 * @identifier _SafeStr_8885 = "_-VN"
 * @identifier _SafeStr_9140 = "_-T2x"
 * @identifier _SafeStr_9872 = "_-20"
 */
