package com.sulake.habbo.avatar
{
   import com.sulake.habbo.avatar.actions._SafeCls_3134;
   import com.sulake.habbo.avatar.structure.animation.AnimationFrame;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import flash.geom.ColorTransform;
   
   public class AvatarImagePartContainer
   {
      
      private var _SafeStr_8714:String;
      
      private var _SafeStr_8245:String;
      
      private var _SafeStr_9576:String;
      
      private var _SafeStr_7794:String;
      
      private var _color:IPartColor;
      
      private var _frames:Array;
      
      private var _action:_SafeCls_3134;
      
      private var _SafeStr_6776:Boolean;
      
      private var _SafeStr_10165:Boolean;
      
      private var _SafeStr_9088:ColorTransform;
      
      private var _SafeStr_9549:int;
      
      public function AvatarImagePartContainer(param1:String, param2:String, param3:String, param4:IPartColor, param5:Array, param6:_SafeCls_3134, param7:Boolean, param8:int, param9:String = "", param10:Boolean = false, param11:Number = 1)
      {
         super();
         _SafeStr_8714 = param1;
         _SafeStr_8245 = param2;
         _SafeStr_7794 = param3;
         _color = param4;
         _frames = param5;
         _action = param6;
         _SafeStr_6776 = param7;
         _SafeStr_9549 = param8;
         _SafeStr_9576 = param9;
         _SafeStr_10165 = param10;
         _SafeStr_9088 = new ColorTransform(1,1,1,param11);
         if(_frames == null)
         {
            _SafeCls_51.log("Null frame list");
         }
         if(_SafeStr_8245 == "ey")
         {
            _SafeStr_6776 = false;
         }
      }
      
      public function getFrameIndex(param1:int) : int
      {
         var _loc3_:AnimationFrame = null;
         if(!_frames || _frames.length == 0)
         {
            return 0;
         }
         var _loc2_:int = param1 % _frames.length;
         if(_frames[_loc2_] is AnimationFrame)
         {
            _loc3_ = _frames[_loc2_];
            return _loc3_.number;
         }
         return _loc2_;
      }
      
      public function getFrameDefinition(param1:int) : AnimationFrame
      {
         var _loc2_:int = param1 % _frames.length;
         if(_frames && _frames.length > _loc2_)
         {
            if(_frames[_loc2_] is AnimationFrame)
            {
               return _frames[_loc2_] as AnimationFrame;
            }
         }
         return null;
      }
      
      public function getCacheableKey(param1:int) : String
      {
         var _loc3_:AnimationFrame = null;
         var _loc2_:int = param1 % _frames.length;
         if(_frames && _frames.length > _loc2_)
         {
            if(_frames[_loc2_] is AnimationFrame)
            {
               _loc3_ = _frames[_loc2_] as AnimationFrame;
               return partId + ":" + _loc3_.assetPartDefinition + ":" + _loc3_.number;
            }
         }
         return partId + ":" + _loc2_;
      }
      
      public function get bodyPartId() : String
      {
         return _SafeStr_8714;
      }
      
      public function get partType() : String
      {
         return _SafeStr_8245;
      }
      
      public function get partId() : String
      {
         return _SafeStr_7794;
      }
      
      public function get color() : IPartColor
      {
         return _color;
      }
      
      public function get action() : _SafeCls_3134
      {
         return _action;
      }
      
      public function set isColorable(param1:Boolean) : void
      {
         _SafeStr_6776 = param1;
      }
      
      public function get isColorable() : Boolean
      {
         return _SafeStr_6776;
      }
      
      public function get paletteMapId() : int
      {
         return _SafeStr_9549;
      }
      
      public function get flippedPartType() : String
      {
         return _SafeStr_9576;
      }
      
      public function get isBlendable() : Boolean
      {
         return _SafeStr_10165;
      }
      
      public function get blendTransform() : ColorTransform
      {
         return _SafeStr_9088;
      }
      
      public function toString() : String
      {
         return [_SafeStr_8714,_SafeStr_8245,_SafeStr_7794].join(":");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_3134 = "_-Z12"
 * @identifier _SafeStr_6776 = "_-N2m"
 * @identifier _SafeStr_7794 = "_-CG"
 * @identifier _SafeStr_8245 = "_-j1L"
 * @identifier _SafeStr_8714 = "_-vJ"
 * @identifier _SafeStr_9088 = "_-N0"
 * @identifier _SafeStr_9549 = "_-72h"
 * @identifier _SafeStr_9576 = "_-02P"
 * @identifier _SafeStr_10165 = "_-X1V"
 */
