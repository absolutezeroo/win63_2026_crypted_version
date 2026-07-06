package com.sulake.habbo.session
{
   import _SafePkg_1789._SafeCls_3846;
   import _SafePkg_1910._SafeCls_2625;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_481;
   
   public class UserDataManager implements _SafeCls_2765
   {
      
      private static const TYPE_USER:int = 1;
      
      private static const TYPE_PET:int = 2;
      
      private static const _SafeStr_11127:int = 3;
      
      private static const _SafeStr_10463:int = 4;
      
      private var _SafeStr_6043:_SafeCls_481;
      
      private var _SafeStr_5762:_SafeCls_481;
      
      private var _userSelectedBadges:_SafeCls_481;
      
      private var _SafeStr_4568:IConnection;
      
      public function UserDataManager()
      {
         super();
         _SafeStr_6043 = new _SafeCls_481();
         _SafeStr_5762 = new _SafeCls_481();
         _userSelectedBadges = new _SafeCls_481();
      }
      
      public function dispose() : void
      {
         _SafeStr_4568 = null;
         _SafeStr_6043.dispose();
         _SafeStr_6043 = null;
         _SafeStr_5762.dispose();
         _SafeStr_5762 = null;
         _userSelectedBadges.dispose();
         _userSelectedBadges = null;
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_4568 = param1;
      }
      
      public function getUserData(param1:int) : _SafeCls_1826
      {
         return getUserDataByType(param1,1);
      }
      
      public function getUserDataByType(param1:int, param2:int) : _SafeCls_1826
      {
         var _loc3_:_SafeCls_1826 = null;
         var _loc4_:_SafeCls_481 = _SafeStr_6043.getValue(param2);
         if(_loc4_ != null)
         {
            _loc3_ = _loc4_.getValue(param1);
         }
         return _loc3_;
      }
      
      public function getUserDataByIndex(param1:int) : _SafeCls_1826
      {
         return _SafeStr_5762.getValue(param1);
      }
      
      public function getUserDataByName(param1:String) : _SafeCls_1826
      {
         for each(var _loc2_ in _SafeStr_5762)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function requestUserSelectedBadges(param1:int) : void
      {
         if(_SafeStr_4568 != null)
         {
            _SafeStr_4568.send(new _SafeCls_3846(param1));
         }
      }
      
      public function getUserSelectedBadges(param1:int) : Array
      {
         var _loc2_:Array = _userSelectedBadges.getValue(param1) as Array;
         if(_loc2_ == null)
         {
            _loc2_ = [];
         }
         return _loc2_;
      }
      
      public function setUserData(param1:_SafeCls_1826) : void
      {
         if(param1 == null)
         {
            return;
         }
         removeUserDataByRoomIndex(param1.roomObjectId);
         var _loc2_:_SafeCls_481 = _SafeStr_6043.getValue(param1.type);
         if(_loc2_ == null)
         {
            _loc2_ = new _SafeCls_481();
            _SafeStr_6043.add(param1.type,_loc2_);
         }
         _loc2_.add(param1.webID,param1);
         _SafeStr_5762.add(param1.roomObjectId,param1);
      }
      
      public function removeUserDataByRoomIndex(param1:int) : void
      {
         var _loc4_:_SafeCls_481 = null;
         var _loc3_:_SafeCls_1826 = null;
         var _loc2_:_SafeCls_1826 = _SafeStr_5762.remove(param1);
         if(_loc2_ != null)
         {
            _loc4_ = _SafeStr_6043.getValue(_loc2_.type);
            if(_loc4_ != null)
            {
               _loc3_ = _loc4_.remove(_loc2_.webID);
               if(_loc3_ != null)
               {
               }
            }
         }
      }
      
      public function setUserSelectedBadges(param1:int, param2:Array) : void
      {
         _userSelectedBadges.remove(param1);
         _userSelectedBadges.add(param1,param2 == null ? [] : param2);
      }
      
      public function updateFigure(param1:int, param2:String, param3:String, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc6_ != null)
         {
            _loc6_.figure = param2;
            _loc6_.sex = param3;
            _loc6_.hasSaddle = param4;
            _loc6_.isRiding = param5;
         }
      }
      
      public function updatePetLevel(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.petLevel = param2;
         }
      }
      
      public function updatePetBreedingStatus(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc6_ != null)
         {
            _loc6_.canBreed = param2;
            _loc6_.canHarvest = param3;
            _loc6_.canRevive = param4;
            _loc6_.hasBreedingPermission = param5;
         }
      }
      
      public function updateCustom(param1:int, param2:String) : void
      {
         var _loc3_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.custom = param2;
         }
      }
      
      public function updateAchievementScore(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.achievementScore = param2;
         }
      }
      
      public function updateBadgesRank(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.badgesRank = param2;
         }
      }
      
      public function markAsBlocked(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.isBlocked = param2;
         }
      }
      
      public function updateNameByIndex(param1:int, param2:String) : void
      {
         var _loc3_:_SafeCls_1826 = getUserDataByIndex(param1);
         if(_loc3_ != null)
         {
            _loc3_.name = param2;
         }
      }
      
      public function getPetUserData(param1:int) : _SafeCls_1826
      {
         return getUserDataByType(param1,2);
      }
      
      public function getRentableBotUserData(param1:int) : _SafeCls_1826
      {
         return getUserDataByType(param1,4);
      }
      
      public function requestPetInfo(param1:int) : void
      {
         var _loc2_:_SafeCls_1826 = getPetUserData(param1);
         if(_loc2_ != null && _SafeStr_4568 != null)
         {
            _SafeStr_4568.send(new _SafeCls_2625(_loc2_.webID));
         }
      }
      
      public function getAllUserIds() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _SafeStr_5762)
         {
            _loc2_.push(_loc1_.webID);
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2625 = "_-EG"
 * @identifier _SafeCls_2765 = "_-M1h"
 * @identifier _SafeCls_3846 = "_-W2D"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1910 = "_-s1N"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_5762 = "_-Jf"
 * @identifier _SafeStr_6043 = "_-D2s"
 * @identifier _SafeStr_10463 = "_-Lt"
 * @identifier _SafeStr_11127 = "_-N2j"
 */
