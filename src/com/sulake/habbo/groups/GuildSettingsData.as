package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_1830;
   
   public class GuildSettingsData
   {
      
      private var _SafeStr_7416:int = 0;
      
      private var _SafeStr_7254:int = 0;
      
      private var _SafeStr_6482:Boolean = false;
      
      public function GuildSettingsData(param1:_SafeCls_1830 = null)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         _SafeStr_7416 = param1.guildType;
         _SafeStr_7254 = param1.guildRightsLevel;
      }
      
      public function get guildType() : int
      {
         return _SafeStr_7416;
      }
      
      public function set guildType(param1:int) : void
      {
         if(param1 != _SafeStr_7416)
         {
            _SafeStr_6482 = true;
         }
         _SafeStr_7416 = param1;
      }
      
      public function get rightsLevel() : int
      {
         return _SafeStr_7254;
      }
      
      public function set rightsLevel(param1:int) : void
      {
         if(param1 != _SafeStr_7254)
         {
            _SafeStr_6482 = true;
         }
         _SafeStr_7254 = param1;
      }
      
      public function get isModified() : Boolean
      {
         return _SafeStr_6482;
      }
      
      public function resetModified() : void
      {
         _SafeStr_6482 = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1830 = "_-U1d"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_6482 = "_-02m"
 * @identifier _SafeStr_7254 = "_-52Z"
 * @identifier _SafeStr_7416 = "_-v5"
 */
