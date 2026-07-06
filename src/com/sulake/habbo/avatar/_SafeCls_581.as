package com.sulake.habbo.avatar
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.habbo.avatar.animation._SafeCls_1805;
   import com.sulake.habbo.avatar.structure._SafeCls_2201;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   
   public interface _SafeCls_581 extends IUnknown
   {
      
      function createAvatarImage(param1:String, param2:String, param3:String = null, param4:_SafeCls_67 = null, param5:_SafeCls_1792 = null) : _SafeCls_1793;
      
      function createBlockedAvatarImage(param1:String, param2:String) : _SafeCls_1793;
      
      function get assets() : _SafeCls_76;
      
      function getFigureData() : _SafeCls_2201;
      
      function getFigureStringWithFigureIds(param1:String, param2:String, param3:Vector.<int>) : String;
      
      function isValidFigureSetForGender(param1:int, param2:String) : Boolean;
      
      function getMandatoryAvatarPartSetIds(param1:String, param2:int) : Array;
      
      function getAssetByName(param1:String) : _SafeCls_1742;
      
      function get mode() : String;
      
      function set mode(param1:String) : void;
      
      function injectFigureData(param1:XML) : void;
      
      function createFigureContainer(param1:String) : _SafeCls_1987;
      
      function isFigureReady(param1:_SafeCls_1987) : Boolean;
      
      function downloadFigure(param1:_SafeCls_1987, param2:_SafeCls_67) : void;
      
      function getAnimationManager() : _SafeCls_1805;
      
      function get events() : IEventDispatcher;
      
      function resetAssetManager() : void;
      
      function resolveClubLevel(param1:_SafeCls_1987, param2:String, param3:Array = null) : int;
      
      function getItemIds() : Array;
      
      function get effectMap() : Dictionary;
      
      function purgeAssets() : void;
      
      function get isReady() : Boolean;
      
      function resetAllCaches() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1792 = "_-o1w"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1805 = "_-XA"
 * @identifier _SafeCls_1987 = "_-OK"
 * @identifier _SafeCls_2201 = "_-y1I"
 */
