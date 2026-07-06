package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_2759;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4408
   {
      
      public function _SafeCls_4408()
      {
         super();
      }
      
      public static function parseItemData(param1:IMessageDataWrapper) : _SafeCls_2759
      {
         var _loc17_:String = null;
         var _loc23_:String = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc21_:int = 0;
         var _loc15_:int = 0;
         var _loc19_:String = null;
         var _loc10_:Array = null;
         var _loc16_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:int = int(param1.readString());
         var _loc7_:int = param1.readInteger();
         var _loc2_:String = param1.readString();
         var _loc5_:String = param1.readString();
         var _loc3_:int = param1.readInteger();
         var _loc4_:int = param1.readInteger();
         var _loc9_:int = param1.readInteger();
         var _loc20_:int = 0;
         var _loc12_:Number = parseFloat(_loc5_);
         if(!isNaN(_loc12_))
         {
            _loc20_ = int(_loc5_);
         }
         _SafeCls_51.log("\n\n PARSING WALL ITEM: ");
         _SafeCls_51.log("wallItemId: " + _loc11_);
         _SafeCls_51.log("wallItemTypeId: " + _loc7_);
         _SafeCls_51.log("location: " + _loc2_);
         _SafeCls_51.log("dataStr: " + _loc5_);
         _SafeCls_51.log("secondsToExpiration: " + _loc3_);
         _SafeCls_51.log("state: " + _loc20_);
         var _loc6_:_SafeCls_2759 = null;
         var _loc22_:Array = null;
         var _loc24_:String = null;
         if(_loc2_.indexOf(":") == 0)
         {
            _loc6_ = new _SafeCls_2759(_loc11_,_loc7_,false);
            _loc22_ = _loc2_.split(" ");
            if(_loc22_.length >= 3)
            {
               _loc17_ = String(_loc22_[0]);
               _loc23_ = String(_loc22_[1]);
               _loc24_ = String(_loc22_[2]);
               if(_loc17_.length > 3 && _loc23_.length > 2)
               {
                  _loc17_ = _loc17_.substr(3);
                  _loc23_ = _loc23_.substr(2);
                  _loc22_ = _loc17_.split(",");
                  if(_loc22_.length >= 2)
                  {
                     _loc13_ = int(_loc22_[0]);
                     _loc14_ = int(_loc22_[1]);
                     _loc22_ = _loc23_.split(",");
                     if(_loc22_.length >= 2)
                     {
                        _loc21_ = int(_loc22_[0]);
                        _loc15_ = int(_loc22_[1]);
                        _loc6_.wallX = _loc13_;
                        _loc6_.wallY = _loc14_;
                        _loc6_.localX = _loc21_;
                        _loc6_.localY = _loc15_;
                        _loc6_.dir = _loc24_;
                        _loc6_.data = _loc5_;
                        _loc6_.state = _loc20_;
                     }
                  }
               }
            }
         }
         else
         {
            _loc6_ = new _SafeCls_2759(_loc11_,_loc7_,true);
            _loc22_ = _loc2_.split(" ");
            if(_loc22_.length >= 2)
            {
               _loc24_ = String(_loc22_[0]);
               if(_loc24_ == "rightwall" || _loc24_ == "frontwall")
               {
                  _loc24_ = "r";
               }
               else
               {
                  _loc24_ = "l";
               }
               _loc19_ = String(_loc22_[1]);
               _loc10_ = _loc19_.split(",");
               if(_loc10_.length >= 3)
               {
                  _loc16_ = 0;
                  _loc18_ = parseFloat(_loc10_[0]);
                  _loc8_ = parseFloat(_loc10_[1]);
                  _loc6_.y = _loc18_;
                  _loc6_.z = _loc8_;
                  _loc6_.dir = _loc24_;
                  _loc6_.data = _loc5_;
                  _loc6_.state = _loc20_;
               }
            }
         }
         _loc6_.usagePolicy = _loc4_;
         _loc6_.ownerId = _loc9_;
         _loc6_.secondsToExpiration = _loc3_;
         return _loc6_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_2759 = "_-ho"
 * @identifier _SafeCls_4408 = "_-h1z"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 */
