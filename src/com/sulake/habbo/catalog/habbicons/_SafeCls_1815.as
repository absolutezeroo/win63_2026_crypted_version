package com.sulake.habbo.catalog.habbicons
{
   import _SafePkg_1920._SafeCls_3291;
   import _SafePkg_1920._SafeCls_1919;
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.runtime.IUnknown;
   
   public interface _SafeCls_1815 extends IUnknown
   {
      
      function get hasLoadedShopData() : Boolean;
      
      function get ownedHabbicons() : Array;
      
      function get recentHabbiconIds() : Array;
      
      function get shopCollections() : Vector.<_SafeCls_3291>;
      
      function get unseenHabbiconCount() : int;
      
      function addEventListener(param1:String, param2:Function) : void;
      
      function removeEventListener(param1:String, param2:Function) : void;
      
      function openHabbiconHub() : void;
      
      function getShopData(param1:Boolean = false) : void;
      
      function getHabbiconInfo(param1:int) : void;
      
      function noteHabbiconUsed(param1:int) : void;
      
      function isUnseenHabbicon(param1:int) : Boolean;
      
      function removeUnseenHabbicon(param1:int) : void;
      
      function resetUnseenHabbicons() : void;
      
      function buyHabbicon(param1:int) : void;
      
      function buyHabbiconCollection(param1:int) : void;
      
      function claimHabbicon(param1:int) : void;
      
      function favoriteHabbicon(param1:int) : void;
      
      function unfavoriteHabbicon(param1:int) : void;
      
      function tryGetOwnedHabbicon(param1:int) : _SafeCls_1919;
      
      function tryGetShopItem(param1:int) : _SafeCls_2626;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1815 = "_-P1V"
 * @identifier _SafeCls_1919 = "_-I1q"
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafePkg_1920 = "_-tm"
 */
