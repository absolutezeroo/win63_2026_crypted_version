package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class AssetButtonParam
   {
      
      private var _assetName:String;
      
      private var _SafeStr_8964:String;
      
      private var _SafeStr_6330:Function;
      
      private var _SafeStr_9780:Boolean;
      
      private var _alignRight:Boolean;
      
      public function AssetButtonParam(param1:String, param2:String, param3:Function, param4:Boolean = false, param5:Boolean = false)
      {
         super();
         _assetName = param1;
         _SafeStr_8964 = param2;
         _SafeStr_6330 = param3;
         _SafeStr_9780 = param4;
         _alignRight = param5;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get tooltip() : String
      {
         return _SafeStr_8964;
      }
      
      public function get onClick() : Function
      {
         return _SafeStr_6330;
      }
      
      public function get isFollowedBySplitter() : Boolean
      {
         return _SafeStr_9780;
      }
      
      public function get alignRight() : Boolean
      {
         return _alignRight;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6330 = "_-cC"
 * @identifier _SafeStr_8964 = "_-NS"
 * @identifier _SafeStr_9780 = "_-B2A"
 */
