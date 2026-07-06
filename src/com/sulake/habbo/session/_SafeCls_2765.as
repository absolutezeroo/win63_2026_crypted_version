package com.sulake.habbo.session
{
   public interface _SafeCls_2765
   {
      
      function setUserData(param1:_SafeCls_1826) : void;
      
      function getUserData(param1:int) : _SafeCls_1826;
      
      function getUserDataByType(param1:int, param2:int) : _SafeCls_1826;
      
      function getUserDataByIndex(param1:int) : _SafeCls_1826;
      
      function getUserDataByName(param1:String) : _SafeCls_1826;
      
      function getUserSelectedBadges(param1:int) : Array;
      
      function requestUserSelectedBadges(param1:int) : void;
      
      function removeUserDataByRoomIndex(param1:int) : void;
      
      function setUserSelectedBadges(param1:int, param2:Array) : void;
      
      function updateFigure(param1:int, param2:String, param3:String, param4:Boolean, param5:Boolean) : void;
      
      function updatePetLevel(param1:int, param2:int) : void;
      
      function updatePetBreedingStatus(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void;
      
      function updateCustom(param1:int, param2:String) : void;
      
      function updateAchievementScore(param1:int, param2:int) : void;
      
      function updateBadgesRank(param1:int, param2:int) : void;
      
      function updateNameByIndex(param1:int, param2:String) : void;
      
      function markAsBlocked(param1:int, param2:Boolean = true) : void;
      
      function getPetUserData(param1:int) : _SafeCls_1826;
      
      function getRentableBotUserData(param1:int) : _SafeCls_1826;
      
      function requestPetInfo(param1:int) : void;
      
      function getAllUserIds() : Array;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2765 = "_-M1h"
 */
