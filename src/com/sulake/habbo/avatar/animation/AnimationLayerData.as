package com.sulake.habbo.avatar.animation
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar.actions.ActiveActionData;
   import com.sulake.habbo.avatar.actions._SafeCls_2769;
   import com.sulake.habbo.avatar.actions._SafeCls_3134;
   
   public class AnimationLayerData implements _SafeCls_2715
   {
      
      public static const _SafeStr_10951:String = "bodypart";
      
      public static const _SafeStr_11572:String = "fx";
      
      private var _SafeStr_4872:String;
      
      private var _action:_SafeCls_2769;
      
      private var _animationFrame:int;
      
      private var _SafeStr_8067:int;
      
      private var _SafeStr_7977:int;
      
      private var _SafeStr_8198:int;
      
      private var _SafeStr_8079:int;
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_6952:String;
      
      private var _items:_SafeCls_481 = new _SafeCls_481();
      
      public function AnimationLayerData(param1:XML, param2:String, param3:_SafeCls_3134)
      {
         super();
         _SafeStr_4872 = String(param1.@id);
         _animationFrame = parseInt(param1.@frame);
         _SafeStr_8067 = parseInt(param1.@dx);
         _SafeStr_7977 = parseInt(param1.@dy);
         _SafeStr_8198 = parseInt(param1.@dz);
         _SafeStr_8079 = parseInt(param1.@dd);
         _SafeStr_4778 = param2;
         _SafeStr_6952 = String(param1.@base);
         for each(var _loc5_ in param1.item)
         {
            _items[String(_loc5_.@id)] = String(_loc5_.@base);
         }
         var _loc4_:String = "";
         if(_SafeStr_6952 != "")
         {
            _loc4_ = String(baseAsInt());
         }
         if(param3 != null)
         {
            _action = new ActiveActionData(param3.state,base);
            _action.definition = param3;
         }
      }
      
      public function get items() : _SafeCls_481
      {
         return _items;
      }
      
      private function baseAsInt() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_6952.length)
         {
            _loc2_ += _SafeStr_6952.charCodeAt(_loc1_);
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get animationFrame() : int
      {
         return _animationFrame;
      }
      
      public function get dx() : int
      {
         return _SafeStr_8067;
      }
      
      public function get dy() : int
      {
         return _SafeStr_7977;
      }
      
      public function get dz() : int
      {
         return _SafeStr_8198;
      }
      
      public function get directionOffset() : int
      {
         return _SafeStr_8079;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get base() : String
      {
         return _SafeStr_6952;
      }
      
      public function get action() : _SafeCls_2769
      {
         return _action;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2715 = "_-gU"
 * @identifier _SafeCls_2769 = "_-2v"
 * @identifier _SafeCls_3134 = "_-Z12"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6952 = "_-K1v"
 * @identifier _SafeStr_7977 = "_-E2o"
 * @identifier _SafeStr_8067 = "_-qR"
 * @identifier _SafeStr_8079 = "_-Q11"
 * @identifier _SafeStr_8198 = "_-W2n"
 * @identifier _SafeStr_10951 = "_-B2V"
 * @identifier _SafeStr_11572 = "_-31f"
 */
