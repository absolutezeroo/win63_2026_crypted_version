package com.sulake.habbo.avatar.cache
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar.actions._SafeCls_2769;
   
   public class AvatarImageBodyPartCache
   {
      
      private var _cache:_SafeCls_481;
      
      private var _SafeStr_5638:_SafeCls_2769;
      
      private var _SafeStr_7697:int;
      
      private var _disposed:Boolean;
      
      public function AvatarImageBodyPartCache()
      {
         super();
         _cache = new _SafeCls_481();
      }
      
      public function setAction(param1:_SafeCls_2769, param2:int) : void
      {
         if(_SafeStr_5638 == null)
         {
            _SafeStr_5638 = param1;
         }
         var _loc3_:AvatarImageActionCache = getActionCache(_SafeStr_5638);
         if(_loc3_ != null)
         {
            _loc3_.setLastAccessTime(param2);
         }
         _SafeStr_5638 = param1;
      }
      
      public function dispose() : void
      {
         var _loc1_:Array = null;
         var _loc3_:AvatarImageActionCache = null;
         if(_disposed)
         {
            return;
         }
         if(_cache)
         {
            _loc1_ = _cache.getKeys();
            for each(var _loc2_ in _loc1_)
            {
               _loc3_ = _cache.getValue(_loc2_) as AvatarImageActionCache;
               if(_loc3_)
               {
                  _loc3_.dispose();
               }
            }
            _cache.dispose();
            _cache = null;
         }
         _SafeStr_5638 = null;
         _SafeStr_7697 = 0;
         _disposed = true;
      }
      
      public function disposeActions(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc5_:AvatarImageActionCache = null;
         var _loc6_:* = null;
         if(_cache == null || _disposed)
         {
            return;
         }
         var _loc4_:Array = _cache.getKeys();
         for each(_loc6_ in _loc4_)
         {
            _loc5_ = _cache.getValue(_loc6_) as AvatarImageActionCache;
            if(_loc5_ != null)
            {
               _loc3_ = _loc5_.getLastAccessTime();
               if(param2 - _loc3_ >= param1)
               {
                  _loc5_.dispose();
                  _cache.remove(_loc6_);
               }
            }
         }
      }
      
      public function getAction() : _SafeCls_2769
      {
         return _SafeStr_5638;
      }
      
      public function setDirection(param1:int) : void
      {
         _SafeStr_7697 = param1;
      }
      
      public function getDirection() : int
      {
         return _SafeStr_7697;
      }
      
      public function getActionCache(param1:_SafeCls_2769 = null) : AvatarImageActionCache
      {
         if(!_SafeStr_5638)
         {
            return null;
         }
         if(param1 == null)
         {
            param1 = _SafeStr_5638;
         }
         if(param1.overridingAction != null)
         {
            return _cache.getValue(param1.overridingAction) as AvatarImageActionCache;
         }
         return _cache.getValue(param1.id) as AvatarImageActionCache;
      }
      
      public function updateActionCache(param1:_SafeCls_2769, param2:AvatarImageActionCache) : void
      {
         if(param1.overridingAction != null)
         {
            _cache.add(param1.overridingAction,param2);
         }
         else
         {
            _cache.add(param1.id,param2);
         }
      }
      
      private function debugInfo(param1:String) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2769 = "_-2v"
 * @identifier _SafeStr_5638 = "_-Q1I"
 * @identifier _SafeStr_7697 = "_-S1b"
 */
