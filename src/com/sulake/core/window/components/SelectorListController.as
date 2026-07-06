package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.geom.Rectangle;
   
   public class SelectorListController extends SelectorController implements ISelectorListWindow
   {
      
      protected var _SafeStr_5124:int = 0;
      
      private var _SafeStr_7955:Boolean = false;
      
      private var _SafeStr_6276:Boolean;
      
      public function SelectorListController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_8851 = false;
      }
      
      public function get spacing() : int
      {
         return _SafeStr_5124;
      }
      
      public function set spacing(param1:int) : void
      {
         _SafeStr_5124 = param1;
         updateSelectableRegion();
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         if(param2.type == "WE_CHILD_ADDED")
         {
            updateSelectableRegion();
         }
         else if(param2.type == "WE_CHILD_RESIZED")
         {
            updateSelectableRegion();
         }
         else if(param2.type == "WE_CHILD_RELOCATED")
         {
            updateSelectableRegion();
         }
         else if(param2.type == "WE_CHILD_REMOVED")
         {
            updateSelectableRegion();
         }
         return super.update(param1,param2);
      }
      
      private function updateSelectableRegion() : void
      {
         var _loc4_:_SafeCls_1728 = null;
         var _loc3_:* = 0;
         if(_SafeStr_7955)
         {
            return;
         }
         _SafeStr_7955 = true;
         var _loc2_:uint = numSelectables;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = getSelectableAt(_loc3_);
            if(_SafeStr_6276)
            {
               _loc4_.y = _loc1_;
               _loc1_ += _loc4_.height + _SafeStr_5124;
            }
            else
            {
               _loc4_.x = _loc1_;
               _loc1_ += _loc4_.width + _SafeStr_5124;
            }
            _loc3_++;
         }
         _SafeStr_7955 = false;
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("spacing",_SafeStr_5124));
         _loc1_.push(createProperty("vertical",_SafeStr_6276));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "spacing":
                  if(_loc2_.value != _SafeStr_5124)
                  {
                     spacing = _loc2_.value as int;
                  }
                  break;
               case "vertical":
                  if(_loc2_.value != _SafeStr_6276)
                  {
                     vertical = _loc2_.value as Boolean;
                  }
            }
         }
         super.properties = param1;
      }
      
      public function get vertical() : Boolean
      {
         return _SafeStr_6276;
      }
      
      public function set vertical(param1:Boolean) : void
      {
         _SafeStr_6276 = param1;
         updateSelectableRegion();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_5124 = "_-Nl"
 * @identifier _SafeStr_6276 = "_-A1d"
 * @identifier _SafeStr_7955 = "_-D1D"
 * @identifier _SafeStr_8851 = "_-e1a"
 */
