package com.sulake.core.window.utils
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getQualifiedClassName;
   
   public class PropertyStruct
   {
      
      public static const _SafeStr_10403:String = "hex";
      
      public static const INT:String = "int";
      
      public static const _SafeStr_10303:String = "uint";
      
      public static const NUMBER:String = "Number";
      
      public static const BOOLEAN:String = "Boolean";
      
      public static const STRING:String = "String";
      
      public static const _SafeStr_10434:String = "Point";
      
      public static const RECTANGLE:String = "Rectangle";
      
      public static const ARRAY:String = "Array";
      
      public static const MAP:String = "Map";
      
      private var _key:String;
      
      private var _SafeStr_4717:Object;
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_7845:Boolean;
      
      private var _SafeStr_10207:Boolean;
      
      private var _SafeStr_7276:Array;
      
      public function PropertyStruct(param1:String, param2:Object, param3:String, param4:Boolean = false, param5:Array = null)
      {
         super();
         _key = param1;
         _SafeStr_4717 = param2;
         _SafeStr_4778 = param3;
         _SafeStr_7845 = param4;
         _SafeStr_10207 = param3 == "Map" || param3 == "Array" || param3 == "Point" || param3 == "Rectangle";
         _SafeStr_7276 = param5;
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function get value() : Object
      {
         return _SafeStr_4717;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get valid() : Boolean
      {
         return _SafeStr_7845;
      }
      
      public function get range() : Array
      {
         return _SafeStr_7276;
      }
      
      public function withNameSpace(param1:String) : PropertyStruct
      {
         return new PropertyStruct(param1 + ":" + _key,_SafeStr_4717,_SafeStr_4778,_SafeStr_7845,_SafeStr_7276);
      }
      
      public function withoutNameSpace() : PropertyStruct
      {
         return new PropertyStruct(_key.replace(/.*:/,""),_SafeStr_4717,_SafeStr_4778,_SafeStr_7845,_SafeStr_7276);
      }
      
      public function withValue(param1:Object) : PropertyStruct
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Boolean = true;
         loop1:
         switch(_SafeStr_4778)
         {
            case "uint":
            case "hex":
               _loc5_ = uint(_SafeStr_4717) != uint(param1);
               break;
            case "int":
               _loc5_ = int(_SafeStr_4717) != int(param1);
               break;
            case "Number":
               _loc5_ = Number(_SafeStr_4717) != Number(param1);
               break;
            case "Boolean":
               _loc5_ = Boolean(_SafeStr_4717) != Boolean(param1);
               break;
            case "String":
               _loc5_ = String(_SafeStr_4717) != String(param1);
               break;
            case "Array":
               _loc2_ = _SafeStr_4717 as Array;
               _loc3_ = param1 as Array;
               if(_loc2_ != null && _loc3_ != null && _loc2_.length == _loc3_.length)
               {
                  _loc5_ = false;
                  _loc4_ = 0;
                  while(true)
                  {
                     if(_loc4_ >= _loc3_.length)
                     {
                        break loop1;
                     }
                     if(_loc2_[_loc4_] != _loc3_[_loc4_])
                     {
                        break;
                     }
                     _loc4_++;
                  }
                  _loc5_ = true;
               }
         }
         if(_loc5_)
         {
            return new PropertyStruct(_key,param1,type,true,_SafeStr_7276);
         }
         return this;
      }
      
      public function toString() : String
      {
         switch(_SafeStr_4778)
         {
            case "hex":
               return "0x" + uint(_SafeStr_4717).toString(16);
            case "Boolean":
               return Boolean(_SafeStr_4717) == true ? "true" : "false";
            case "Point":
               return "Point(" + Point(_SafeStr_4717).x + ", " + Point(_SafeStr_4717).y + ")";
            case "Rectangle":
               return "Rectangle(" + Rectangle(_SafeStr_4717).x + ", " + Rectangle(_SafeStr_4717).y + ", " + Rectangle(_SafeStr_4717).width + ", " + Rectangle(_SafeStr_4717).height + ")";
            default:
               return String(value);
         }
      }
      
      public function toXMLString() : String
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc5_:_SafeCls_481 = null;
         var _loc2_:Array = null;
         var _loc6_:Point = null;
         var _loc1_:Rectangle = null;
         switch(_SafeStr_4778)
         {
            case "Map":
               _loc5_ = _SafeStr_4717 as _SafeCls_481;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_4778 + ">\r";
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length)
               {
                  _loc3_ += "<var key=\"" + _loc5_.getKey(_loc4_) + "\" value=\"" + _loc5_.getWithIndex(_loc4_) + "\" type=\"" + getQualifiedClassName(_loc5_.getWithIndex(_loc4_)) + "\" />\r";
                  _loc4_++;
               }
               _loc3_ += "</" + _SafeStr_4778 + ">\r</value>\r</var>";
               break;
            case "Array":
               _loc2_ = _SafeStr_4717 as Array;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_4778 + ">\r";
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc3_ += "<var key=\"" + String(_loc4_) + "\" value=\"" + _loc2_[_loc4_] + "\" type=\"" + getQualifiedClassName(_loc2_[_loc4_]) + "\" />\r";
                  _loc4_++;
               }
               _loc3_ += "</" + _SafeStr_4778 + ">\r</value>\r</var>";
               break;
            case "Point":
               _loc6_ = _SafeStr_4717 as Point;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_4778 + ">\r";
               _loc3_ += "<var key=\"x\" value=\"" + _loc6_.x + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"y\" value=\"" + _loc6_.y + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "</" + _SafeStr_4778 + ">\r</value>\r</var>";
               break;
            case "Rectangle":
               _loc1_ = _SafeStr_4717 as Rectangle;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_4778 + ">\r";
               _loc3_ += "<var key=\"x\" value=\"" + _loc1_.x + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"y\" value=\"" + _loc1_.y + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"width\" value=\"" + _loc1_.width + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"height\" value=\"" + _loc1_.height + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "</" + _SafeStr_4778 + ">\r</value>\r</var>";
               break;
            case "hex":
               _loc3_ = "<var key=\"" + _key + "\" value=\"" + "0x" + uint(_SafeStr_4717).toString(16) + "\" type=\"" + _SafeStr_4778 + "\" />";
               break;
            default:
               _loc3_ = "<var key=\"" + _key + "\" value=\"" + _SafeStr_4717 + "\" type=\"" + _SafeStr_4778 + "\" />";
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_7276 = "_-qV"
 * @identifier _SafeStr_7845 = "_-w1P"
 * @identifier _SafeStr_10207 = "_-6A"
 * @identifier _SafeStr_10303 = "_-c1g"
 * @identifier _SafeStr_10403 = "_-92l"
 * @identifier _SafeStr_10434 = "_-v1z"
 */
