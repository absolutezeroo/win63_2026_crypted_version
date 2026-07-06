package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   
   public class GuideStatusBubble implements _SafeCls_2485
   {
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_5171:BitmapDataAsset;
      
      private var _SafeStr_4736:AvatarVisualization;
      
      private var _relativeDepth:Number = 0;
      
      private var _status:int;
      
      public function GuideStatusBubble(param1:int, param2:AvatarVisualization, param3:int)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4736 = param2;
         _status = param3;
      }
      
      public function set relativeDepth(param1:Number) : void
      {
         _relativeDepth = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4736 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_4736 = null;
         _SafeStr_5171 = null;
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         if(_SafeStr_5171 && param1)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
         }
         return false;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!param1)
         {
            return;
         }
         param1.visible = true;
         param1.relativeDepth = _relativeDepth;
         param1.alpha = 255;
         var _loc5_:int = 64;
         var _loc6_:String = _status == 1 ? "user_guide_bubble_png" : "user_guide_requester_bubble_png";
         if(param2 < 48)
         {
            _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset(_loc6_) as BitmapDataAsset;
            _loc3_ = -19;
            _loc4_ = -80;
            _loc5_ = 32;
         }
         else
         {
            _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset(_loc6_) as BitmapDataAsset;
            _loc3_ = -19;
            _loc4_ = -120;
         }
         if(_SafeStr_4736.posture == "sit")
         {
            _loc4_ += _loc5_ / 2;
         }
         else if(_SafeStr_4736.posture == "lay")
         {
            _loc4_ += _loc5_;
         }
         if(_SafeStr_5171 != null)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
            param1.offsetX = _loc3_;
            param1.offsetY = _loc4_;
            param1.relativeDepth = -0.02;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2485 = "_-GZ"
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5171 = "_-aU"
 */
