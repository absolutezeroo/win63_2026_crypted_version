package com.sulake.habbo.friendbar.onBoardingHc
{
   import com.sulake.habbo.communication._SafeCls_73;
   import onBoardingHcUi.IUIContext;
   
   public interface _SafeCls_2378 extends IUIContext
   {
      
      function getLocalization(param1:String, param2:String = null) : String;
      
      function getProperty(param1:String, param2:String = null) : String;
      
      function nameChangeCompleted(param1:Boolean = true) : void;
      
      function showHideButtons(param1:Boolean) : void;
      
      function setNameGender(param1:String, param2:Boolean) : void;
      
      function editorFinished() : void;
      
      function get communicationManager() : _SafeCls_73;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_2378 = "_-b1o"
 */
