package
{
   import flash.display.Sprite;
   import flash.net.LocalConnection;
   import flash.utils.ByteArray;
   
   public class _SafeCls_1
   {
      
      private var _SafeStr_8:Class = _SafeCls_4;
      
      private var _SafeStr_7:Class = _SafeCls_3;
      
      public function _SafeCls_1()
      {
         super();
      }
      
      public function _SafeStr_12(param1:Sprite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc12_:String = null;
         var _loc2_:Array = [];
         var _loc3_:String = "";
         var _loc6_:String = param1.loaderInfo.loaderURL;
         var _loc7_:String = new LocalConnection().domain;
         var _loc8_:Array = this._SafeStr_13().split("|");
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc12_ = (_loc8_[_loc9_] as String).toLocaleLowerCase();
            if(_loc12_ == "?")
            {
               _loc5_ = true;
            }
            else if(_loc12_.indexOf("localhost") != -1)
            {
               _loc4_ = true;
            }
            else if(_loc12_.indexOf("http:") == 0 || _loc12_.indexOf("https:") == 0)
            {
               _loc2_.push(_loc12_);
            }
            else
            {
               if(_loc3_ != "")
               {
                  _loc3_ += "|";
               }
               if(_loc12_.indexOf("*.") == 0)
               {
                  _loc12_ = _loc12_.replace("*.","((\\w|-|_)+\\.)*");
               }
               _loc3_ += _loc12_;
            }
            _loc9_++;
         }
         var _loc10_:RegExp = new RegExp("^http(|s)://((www)+\\.)*(" + _loc3_ + ")","i");
         if(_loc7_.toLowerCase() == "localhost")
         {
            if(_loc4_)
            {
               return true;
            }
            if(_loc5_)
            {
               param1.width = 0;
               param1.height = 0;
               return false;
            }
         }
         if(_loc10_.test(_loc6_))
         {
            return true;
         }
         var _loc11_:int = 0;
         while(_loc11_ < _loc2_.length)
         {
            if(_loc6_.indexOf(_loc2_[_loc11_]) == 0)
            {
               return true;
            }
            _loc11_++;
         }
         if(_loc3_.length == 0 && _loc2_.length == 0 && _loc5_)
         {
            return true;
         }
         param1.width = 0;
         param1.height = 0;
         return false;
      }
      
      private function _SafeStr_13() : String
      {
         var _loc1_:ByteArray = new this._SafeStr_8() as ByteArray;
         var _loc2_:_SafeCls_2 = new _SafeCls_2(new this._SafeStr_7() as ByteArray);
         _loc2_._SafeStr_13(_loc1_);
         _loc1_.position = 0;
         return _loc1_.readUTFBytes(_loc1_.length);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1 = "_o_-_--"
 * @identifier _SafeCls_2 = "_o_-__"
 * @identifier _SafeCls_3 = "_o_--"
 * @identifier _SafeCls_4 = "_o_--_-"
 * @identifier _SafeStr_7 = "_o_----"
 * @identifier _SafeStr_8 = "_o_--_"
 * @identifier _SafeStr_12 = "_o_---_"
 * @identifier _SafeStr_13 = "_o_-___-"
 */
