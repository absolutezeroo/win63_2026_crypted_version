package _SafePkg_2102
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data._SafeCls_1945;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2808
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4555:Number = 0;
      
      private var _SafeStr_4557:Number = 0;
      
      private var _SafeStr_4713:Number = 0;
      
      private var _SafeStr_5422:int = 0;
      
      private var _SafeStr_5754:int = 0;
      
      private var _SafeStr_5712:int = 0;
      
      private var _SafeStr_6950:Number = 0;
      
      private var _SafeStr_4778:int = 0;
      
      private var _SafeStr_7590:int = -1;
      
      private var _SafeStr_4597:int = 0;
      
      private var _SafeStr_4556:IStuffData = new _SafeCls_1945();
      
      private var _expiryTime:int = 0;
      
      private var _SafeStr_9192:int;
      
      private var _SafeStr_5889:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_9569:String = null;
      
      private var _SafeStr_4662:Boolean = false;
      
      private var _SafeStr_7084:Boolean = false;
      
      public function _SafeCls_2808(param1:int)
      {
         super();
         _SafeStr_4872 = param1;
      }
      
      public function setReadOnly() : void
      {
         _SafeStr_4662 = true;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function set x(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4555 = param1;
         }
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function set y(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4557 = param1;
         }
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function set z(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4713 = param1;
         }
      }
      
      public function get dir() : int
      {
         return _SafeStr_5422;
      }
      
      public function set dir(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5422 = param1;
         }
      }
      
      public function get sizeX() : int
      {
         return _SafeStr_5754;
      }
      
      public function set sizeX(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5754 = param1;
         }
      }
      
      public function get sizeY() : int
      {
         return _SafeStr_5712;
      }
      
      public function set sizeY(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5712 = param1;
         }
      }
      
      public function get sizeZ() : Number
      {
         return _SafeStr_6950;
      }
      
      public function set sizeZ(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_6950 = param1;
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function set type(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4778 = param1;
         }
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function set state(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4597 = param1;
         }
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_4556;
      }
      
      public function set data(param1:IStuffData) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4556 = param1;
         }
      }
      
      public function get staticClass() : String
      {
         return _SafeStr_9569;
      }
      
      public function set staticClass(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9569 = param1;
         }
      }
      
      public function get extra() : int
      {
         return _SafeStr_7590;
      }
      
      public function set extra(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_7590 = param1;
         }
      }
      
      public function get expiryTime() : int
      {
         return _expiryTime;
      }
      
      public function set expiryTime(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _expiryTime = param1;
         }
      }
      
      public function get usagePolicy() : int
      {
         return _SafeStr_9192;
      }
      
      public function set usagePolicy(param1:int) : void
      {
         _SafeStr_9192 = param1;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_5889 = param1;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function get trustedSender() : Boolean
      {
         return _SafeStr_7084;
      }
      
      public function set trustedSender(param1:Boolean) : void
      {
         _SafeStr_7084 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1945 = "_-r6"
 * @identifier _SafeCls_2808 = "_-B1n"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4662 = "_-C2Y"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5422 = "_-Y1J"
 * @identifier _SafeStr_5712 = "_-yy"
 * @identifier _SafeStr_5754 = "_-OZ"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6950 = "_-Je"
 * @identifier _SafeStr_7084 = "_-Q1R"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_9192 = "_-x1p"
 * @identifier _SafeStr_9569 = "_-oO"
 */
