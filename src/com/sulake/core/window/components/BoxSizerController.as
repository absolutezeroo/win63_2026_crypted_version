package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.geom.Rectangle;
   
   public class BoxSizerController extends ContainerController implements _SafeCls_3079
   {
      
      private var _SafeStr_5124:int = 5;
      
      private var _SafeStr_6302:int = 8;
      
      private var _SafeStr_6447:int = 8;
      
      private var _SafeStr_6276:Boolean = false;
      
      private var _SafeStr_8620:Boolean = true;
      
      public function BoxSizerController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         switch(param2.type)
         {
            case "WE_CHILD_RELOCATED":
            case "WE_CHILD_REMOVED":
            case "WE_CHILD_ADDED":
            case "WE_CHILD_RESIZED":
            case "WE_RESIZED":
            case "WE_CHILD_VISIBILITY":
               arrangeChildren();
         }
         return super.update(param1,param2);
      }
      
      private function arrangeChildren() : void
      {
         var _loc4_:* = null;
         if(!_SafeStr_8620)
         {
            return;
         }
         var _loc1_:_SafeCls_1728 = null;
         var _loc3_:int = calculateSpaceForRelatives();
         var _loc2_:int = getRelativeValuesSum();
         if(!_SafeStr_6276)
         {
            for each(_loc4_ in _children)
            {
               if(_loc4_.visible)
               {
                  if(!_loc1_)
                  {
                     _loc4_.x = _SafeStr_6302;
                  }
                  else
                  {
                     _loc4_.x = _loc1_.x + _loc1_.width + _SafeStr_5124;
                  }
                  _loc4_.y = _SafeStr_6447;
                  if(getRelativeValue(_loc4_) > 0)
                  {
                     _loc4_.width = _loc3_ * getRelativeValue(_loc4_) / _loc2_;
                  }
                  _loc1_ = _loc4_;
               }
            }
         }
         else
         {
            for each(_loc4_ in _children)
            {
               if(_loc4_.visible)
               {
                  if(!_loc1_)
                  {
                     _loc4_.y = _SafeStr_6447;
                  }
                  else
                  {
                     _loc4_.y = _loc1_.y + _loc1_.height + _SafeStr_5124;
                  }
                  _loc4_.x = _SafeStr_6302;
                  if(getRelativeValue(_loc4_) > 0)
                  {
                     _loc4_.height = _loc3_ * getRelativeValue(_loc4_) / _loc2_;
                  }
                  _loc1_ = _loc4_;
               }
            }
         }
      }
      
      private function getRelativeValue(param1:_SafeCls_1728) : int
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.tags.length)
         {
            _loc3_ = param1.tags[_loc2_];
            if(_loc3_.indexOf("relative") != -1)
            {
               _loc4_ = int(_loc3_.slice(_loc3_.indexOf("(") + 1,_loc3_.indexOf(")")));
               if(_loc4_ < 0)
               {
                  _loc4_ = 0;
               }
               param1.tags.splice(_loc2_,1,"relative(" + _loc4_ + ")");
            }
            _loc2_++;
         }
         return _loc4_;
      }
      
      private function getRelativeValuesSum() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _children)
         {
            if(_loc2_.visible)
            {
               _loc1_ += getRelativeValue(_loc2_);
            }
         }
         return _loc1_;
      }
      
      private function calculateSpaceForRelatives() : int
      {
         var _loc1_:int = _SafeStr_6276 ? this.height - _SafeStr_6447 * 2 : this.width - _SafeStr_6302 * 2;
         for each(var _loc2_ in _children)
         {
            if(_loc2_.visible != false)
            {
               if(getRelativeValue(_loc2_) == 0)
               {
                  if(_SafeStr_6276)
                  {
                     _loc1_ -= _loc2_.height + _SafeStr_5124;
                  }
                  else
                  {
                     _loc1_ -= _loc2_.width + _SafeStr_5124;
                  }
               }
               else
               {
                  _loc1_ -= _SafeStr_5124;
               }
            }
         }
         return _loc1_ + _SafeStr_5124;
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("spacing",_SafeStr_5124));
         _loc1_.push(createProperty("vertical",_SafeStr_6276));
         _loc1_.push(createProperty("padding_horizontal",_SafeStr_6302));
         _loc1_.push(createProperty("padding_vertical",_SafeStr_6447));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "spacing":
                  _SafeStr_5124 = _loc2_.value as int;
                  break;
               case "padding_horizontal":
                  _SafeStr_6302 = _loc2_.value as int;
                  break;
               case "padding_vertical":
                  _SafeStr_6447 = _loc2_.value as int;
                  break;
               case "vertical":
                  _SafeStr_6276 = _loc2_.value as Boolean;
            }
         }
         super.properties = param1;
         arrangeChildren();
      }
      
      public function setHorizontalPadding(param1:int) : void
      {
         _SafeStr_6302 = param1;
         arrangeChildren();
      }
      
      public function setVerticalPadding(param1:int) : void
      {
         _SafeStr_6447 = param1;
         arrangeChildren();
      }
      
      public function setSpacing(param1:int) : void
      {
         _SafeStr_5124 = param1;
         arrangeChildren();
      }
      
      public function setVertical(param1:Boolean) : void
      {
         _SafeStr_6276 = param1;
         arrangeChildren();
      }
      
      public function setAutoRearrange(param1:Boolean) : void
      {
         _SafeStr_8620 = param1;
         if(param1)
         {
            arrangeChildren();
         }
      }
      
      public function getAutoRearrange() : Boolean
      {
         return _SafeStr_8620;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3079 = "_-8V"
 * @identifier _SafeStr_5124 = "_-Nl"
 * @identifier _SafeStr_6276 = "_-A1d"
 * @identifier _SafeStr_6302 = "_-P2h"
 * @identifier _SafeStr_6447 = "_-o1Y"
 * @identifier _SafeStr_8620 = "_-W2k"
 */
