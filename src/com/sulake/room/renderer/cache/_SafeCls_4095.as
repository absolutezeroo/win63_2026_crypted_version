package com.sulake.room.renderer.cache
{
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4095
   {
      
      private var _SafeStr_8957:String = "";
      
      private var _SafeStr_7791:int = -1;
      
      private var _SafeStr_9556:int = -1;
      
      private var _SafeStr_7272:Vector3d = new Vector3d();
      
      private var _SafeStr_6140:Vector3d = null;
      
      private var _SafeStr_5818:Vector3d = null;
      
      private var _SafeStr_9543:Boolean = false;
      
      public function _SafeCls_4095(param1:String)
      {
         super();
         _SafeStr_8957 = param1;
         _SafeStr_6140 = new Vector3d();
         _SafeStr_5818 = new Vector3d();
      }
      
      public function get locationChanged() : Boolean
      {
         return _SafeStr_9543;
      }
      
      public function dispose() : void
      {
         _SafeStr_6140 = null;
         _SafeStr_5818 = null;
      }
      
      public function getScreenLocation(param1:IRoomObject, param2:IRoomGeometry) : IVector3d
      {
         var _loc7_:IVector3d = null;
         var _loc3_:Number = NaN;
         var _loc5_:IVector3d = null;
         if(param1 == null || param2 == null)
         {
            return null;
         }
         var _loc4_:Boolean = false;
         var _loc6_:IVector3d = param1.getLocation();
         if(param2.updateId != _SafeStr_7791 || param1.getUpdateID() != _SafeStr_9556)
         {
            _SafeStr_9556 = param1.getUpdateID();
            if(param2.updateId != _SafeStr_7791 || _loc6_.x != _SafeStr_7272.x || _loc6_.y != _SafeStr_7272.y || _loc6_.z != _SafeStr_7272.z)
            {
               _SafeStr_7791 = param2.updateId;
               _SafeStr_7272.assign(_loc6_);
               _loc4_ = true;
            }
         }
         _SafeStr_9543 = _loc4_;
         if(_loc4_)
         {
            _loc7_ = param2.getScreenPosition(_loc6_);
            if(_loc7_ == null)
            {
               return null;
            }
            _loc3_ = param1.getModel().getNumber(_SafeStr_8957);
            if(isNaN(_loc3_) || _loc3_ == 0)
            {
               _SafeStr_5818.x = Math.round(_loc6_.x);
               _SafeStr_5818.y = Math.round(_loc6_.y);
               _SafeStr_5818.z = _loc6_.z;
               if(_SafeStr_5818.x != _loc6_.x || _SafeStr_5818.y != _loc6_.y)
               {
                  _loc5_ = param2.getScreenPosition(_SafeStr_5818);
                  _SafeStr_6140.assign(_loc7_);
                  if(_loc5_ != null)
                  {
                     _SafeStr_6140.z = _loc5_.z;
                  }
               }
               else
               {
                  _SafeStr_6140.assign(_loc7_);
               }
            }
            else
            {
               _SafeStr_6140.assign(_loc7_);
            }
         }
         return _SafeStr_6140;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4095 = "_-a1w"
 * @identifier _SafeStr_5818 = "_-t0"
 * @identifier _SafeStr_6140 = "_-qe"
 * @identifier _SafeStr_7272 = "_-w1c"
 * @identifier _SafeStr_7791 = "_-h1e"
 * @identifier _SafeStr_8957 = "_-x1M"
 * @identifier _SafeStr_9543 = "_-RX"
 * @identifier _SafeStr_9556 = "_-x1m"
 */
