package com.sulake.habbo.friendbar.landingview.layout
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.*;
   import flash.events.EventDispatcher;
   
   public class MovingBackgroundObjects implements _SafeCls_47, _SafeCls_64
   {
      
      private static const MAX_OBJECTS:int = 20;
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_4940:Array = [];
      
      private var _SafeStr_5709:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_4546:EventDispatcher = new EventDispatcher();
      
      private var _timingCode:String = "";
      
      public function MovingBackgroundObjects(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         initializeObjectTypeMapping();
      }
      
      private function initializeObjectTypeMapping() : void
      {
         _SafeStr_5709.add("line",_SafeCls_4477.CLASS_LINEAR);
         _SafeStr_5709.add("spiral",_SafeCls_4477.CLASS_SPIRAL);
         _SafeStr_5709.add("animated",_SafeCls_4477.CLASS_STATIC_ANIMATED);
         _SafeStr_5709.add("randomwalk",_SafeCls_4477.CLASS_RANDOM_WALK);
      }
      
      public function dispose() : void
      {
         _landingView = null;
         for each(var _loc1_ in _SafeStr_4940)
         {
            _loc1_.dispose();
         }
         _SafeStr_4940 = null;
         _SafeStr_5709.reset();
         _SafeStr_5709 = null;
         _SafeStr_4546 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize(param1:_SafeCls_1828) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:BackgroundObject = null;
         param1 = _SafeCls_1828(param1.findChildByName("moving_objects_container"));
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_4940.length > 0)
         {
            return;
         }
         _loc4_ = 1;
         while(_loc4_ <= 20)
         {
            if(_timingCode == "")
            {
               _loc2_ = _landingView.getProperty("landing.view.bgobject." + _loc4_);
            }
            else
            {
               _loc2_ = _landingView.getProperty("landing.view." + _timingCode + ".bgobject." + _loc4_);
            }
            if(_loc2_ != "")
            {
               _loc3_ = getObjectByDataContent(_loc4_,_loc2_,param1);
               if(_loc3_ != null)
               {
                  _SafeStr_4940.push(_loc3_);
               }
            }
            _loc4_++;
         }
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_4940)
         {
            _loc2_.update(param1);
         }
      }
      
      private function getObjectByDataContent(param1:int, param2:String, param3:_SafeCls_1828) : BackgroundObject
      {
         var _loc6_:String = null;
         var _loc5_:Class = null;
         var _loc4_:Array = param2.split(";");
         if(_loc4_.length >= 2)
         {
            _loc6_ = _loc4_[1];
            _loc5_ = _SafeStr_5709.getValue(_loc6_);
            if(_loc5_ != null)
            {
               return new _loc5_(param1,param3,_SafeStr_4546,_landingView,param2);
            }
         }
         return null;
      }
      
      public function set timingCode(param1:String) : void
      {
         _timingCode = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4477 = "_-D1o"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4940 = "_-vS"
 * @identifier _SafeStr_5709 = "_-T1s"
 */
