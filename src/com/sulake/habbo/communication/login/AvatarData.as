package com.sulake.habbo.communication.login
{
   public class AvatarData
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_9950:String;
      
      private var _name:String;
      
      private var _SafeStr_7860:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _head_figure:String;
      
      private var _last_access:int;
      
      private var _SafeStr_10238:Boolean;
      
      private var _SafeStr_10300:Boolean;
      
      private var _creationTime:String;
      
      public function AvatarData(param1:Object)
      {
         super();
         if(param1 != null)
         {
            _SafeStr_9950 = param1.uniqueId;
            _name = param1.name;
            _SafeStr_7860 = param1.motto;
            _SafeStr_5551 = param1.figureString;
            _SafeStr_4645 = param1.gender;
            _last_access = param1.lastWebAccess;
            _SafeStr_10238 = param1.habboClubMember == "true";
            _SafeStr_10300 = param1.buildersClubMember == "true";
            _creationTime = param1.creationTime;
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function get uniqueId() : String
      {
         return _SafeStr_9950;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get head_figure() : String
      {
         return _head_figure;
      }
      
      public function get last_access() : int
      {
         return _last_access;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_9950 = "_-y1p"
 * @identifier _SafeStr_10238 = "_-F1M"
 * @identifier _SafeStr_10300 = "_-7m"
 */
