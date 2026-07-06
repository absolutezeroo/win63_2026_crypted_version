package com.sulake.habbo.avatar.geometry
{
   import flash.utils.Dictionary;
   
   public class AvatarSet
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_7485:Dictionary;
      
      private var _SafeStr_8553:Array;
      
      private var _SafeStr_9599:Array;
      
      private var _isMain:Boolean;
      
      public function AvatarSet(param1:XML)
      {
         var _loc4_:AvatarSet = null;
         super();
         _SafeStr_4872 = String(param1.@id);
         var _loc3_:String = String(param1.@main);
         _isMain = _loc3_ == null ? false : Boolean(parseInt(_loc3_));
         _SafeStr_7485 = new Dictionary();
         _SafeStr_8553 = [];
         for each(var _loc6_ in param1.avatarset)
         {
            _loc4_ = new AvatarSet(_loc6_);
            _SafeStr_7485[String(_loc6_.@id)] = _loc4_;
         }
         for each(var _loc2_ in param1.bodypart)
         {
            _SafeStr_8553.push(String(_loc2_.@id));
         }
         var _loc5_:Array = _SafeStr_8553.concat();
         for each(_loc4_ in _SafeStr_7485)
         {
            _loc5_ = _loc5_.concat(_loc4_.getBodyParts());
         }
         _SafeStr_9599 = _loc5_;
      }
      
      public function findAvatarSet(param1:String) : AvatarSet
      {
         if(param1 == _SafeStr_4872)
         {
            return this;
         }
         for each(var _loc2_ in _SafeStr_7485)
         {
            if(_loc2_.findAvatarSet(param1) != null)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getBodyParts() : Array
      {
         return _SafeStr_9599.concat();
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get isMain() : Boolean
      {
         if(_isMain)
         {
            return true;
         }
         for each(var _loc1_ in _SafeStr_7485)
         {
            if(_loc1_.isMain)
            {
               return true;
            }
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7485 = "_-yb"
 * @identifier _SafeStr_8553 = "_-81I"
 * @identifier _SafeStr_9599 = "_-Zw"
 */
