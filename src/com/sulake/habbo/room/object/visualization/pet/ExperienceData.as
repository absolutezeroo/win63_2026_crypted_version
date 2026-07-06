package com.sulake.habbo.room.object.visualization.pet
{
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class ExperienceData
   {
      
      private var _SafeStr_4644:BitmapData;
      
      private var _SafeStr_9798:Boolean;
      
      private var _SafeStr_6403:BitmapData;
      
      private var _amount:int = -1;
      
      private var _alpha:int;
      
      public function ExperienceData(param1:BitmapData, param2:Boolean = true)
      {
         super();
         _SafeStr_4644 = param1;
         _SafeStr_9798 = param2;
         if(_SafeStr_4644 != null)
         {
            _SafeStr_6403 = _SafeStr_4644.clone();
         }
         setExperience(0);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6403)
         {
            _SafeStr_6403.dispose();
            _SafeStr_6403 = null;
         }
         if(_SafeStr_4644 != null)
         {
            if(_SafeStr_9798)
            {
               _SafeStr_4644.dispose();
            }
            _SafeStr_4644 = null;
         }
      }
      
      public function get alpha() : int
      {
         return _alpha;
      }
      
      public function set alpha(param1:int) : void
      {
         _alpha = param1;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4644;
      }
      
      public function setExperience(param1:int) : void
      {
         if(_amount == param1 || _SafeStr_4644 == null)
         {
            return;
         }
         _SafeStr_4644.copyPixels(_SafeStr_6403,_SafeStr_6403.rect,new Point(0,0));
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.font = "Volter";
         _loc2_.color = 16777215;
         _loc2_.size = 9;
         var _loc3_:TextField = new TextField();
         _loc3_.embedFonts = true;
         _loc3_.width = 30;
         _loc3_.height = 12;
         _loc3_.background = true;
         _loc3_.backgroundColor = 3871388928;
         _loc3_.defaultTextFormat = _loc2_;
         _loc3_.text = "+" + param1;
         var _loc4_:Matrix = new Matrix();
         _loc4_.translate(15,19);
         _SafeStr_4644.draw(_loc3_,_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4644 = "_-G1K"
 * @identifier _SafeStr_6403 = "_-A19"
 * @identifier _SafeStr_9798 = "_-B1v"
 */
