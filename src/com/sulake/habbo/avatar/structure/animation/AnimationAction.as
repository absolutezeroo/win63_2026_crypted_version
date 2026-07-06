package com.sulake.habbo.avatar.structure.animation
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class AnimationAction
   {
      
      public static const DEFAULT_OFFSET:Point = new Point(0,0);
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_7607:Dictionary;
      
      private var _SafeStr_8624:_SafeCls_481;
      
      private var _SafeStr_5360:int;
      
      private var _frameIndexes:Array;
      
      public function AnimationAction(param1:XML)
      {
         var _loc10_:AnimationActionPart = null;
         var _loc5_:int = 0;
         var _loc12_:_SafeCls_481 = null;
         var _loc6_:int = 0;
         var _loc4_:_SafeCls_481 = null;
         var _loc11_:String = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_8624 = new _SafeCls_481();
         super();
         _SafeStr_4872 = String(param1.@id);
         _SafeStr_7607 = new Dictionary();
         for each(var _loc8_ in param1.part)
         {
            _loc10_ = new AnimationActionPart(_loc8_);
            _SafeStr_7607[String(_loc8_["set-type"])] = _loc10_;
            _SafeStr_5360 = Math.max(_SafeStr_5360,_loc10_.frames.length);
         }
         _frameIndexes = [];
         for each(var _loc2_ in param1.offsets.frame)
         {
            _loc5_ = parseInt(_loc2_.@id);
            _SafeStr_5360 = Math.max(_SafeStr_5360,_loc5_);
            _loc12_ = new _SafeCls_481();
            _SafeStr_8624[_loc5_] = _loc12_;
            for each(var _loc9_ in _loc2_.directions.direction)
            {
               _loc6_ = parseInt(_loc9_.@id);
               _loc4_ = new _SafeCls_481();
               _loc12_[_loc6_] = _loc4_;
               for each(var _loc7_ in _loc9_.bodypart)
               {
                  _loc11_ = String(_loc7_.@id);
                  _loc13_ = _loc7_.hasOwnProperty("@dx") ? parseInt(_loc7_.@dx) : 0;
                  _loc14_ = _loc7_.hasOwnProperty("@dy") ? parseInt(_loc7_.@dy) : 0;
                  _loc4_[_loc11_] = new Point(_loc13_,_loc14_);
               }
            }
            _frameIndexes.push(_loc5_);
            _loc3_ = parseInt(_loc2_.@repeats);
            if(_loc3_ > 1)
            {
               while(--_loc3_ > 0)
               {
                  _frameIndexes.push(_loc5_);
               }
            }
         }
      }
      
      public function getPart(param1:String) : AnimationActionPart
      {
         return _SafeStr_7607[param1] as AnimationActionPart;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get parts() : Dictionary
      {
         return _SafeStr_7607;
      }
      
      public function get frameCount() : int
      {
         return _SafeStr_5360;
      }
      
      public function getFrameBodyPartOffset(param1:int, param2:int, param3:String) : Point
      {
         var _loc8_:Point = null;
         var _loc6_:_SafeCls_481 = null;
         var _loc7_:int = param2 % _frameIndexes.length;
         var _loc4_:int = int(_frameIndexes[_loc7_]);
         var _loc5_:_SafeCls_481 = _SafeStr_8624[_loc4_];
         if(_loc5_)
         {
            _loc6_ = _loc5_[param1];
            if(_loc6_)
            {
               _loc8_ = _loc6_[param3];
            }
         }
         return _loc8_ ?? DEFAULT_OFFSET;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5360 = "_-lb"
 * @identifier _SafeStr_7607 = "_-A1x"
 * @identifier _SafeStr_8624 = "_-X2o"
 */
