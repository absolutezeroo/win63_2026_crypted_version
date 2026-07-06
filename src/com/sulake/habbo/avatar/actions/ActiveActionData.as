package com.sulake.habbo.avatar.actions
{
   public class ActiveActionData implements _SafeCls_2769
   {
      
      private var _SafeStr_7459:String = "";
      
      private var _SafeStr_5922:String = "";
      
      private var _SafeStr_6894:_SafeCls_3134;
      
      private var _startFrame:int = 0;
      
      private var _overridingAction:String;
      
      public function ActiveActionData(param1:String, param2:String = "", param3:int = 0)
      {
         super();
         _SafeStr_7459 = param1;
         _SafeStr_5922 = param2;
         _startFrame = param3;
      }
      
      public function get actionType() : String
      {
         return _SafeStr_7459;
      }
      
      public function get actionParameter() : String
      {
         return _SafeStr_5922;
      }
      
      public function get definition() : _SafeCls_3134
      {
         return _SafeStr_6894;
      }
      
      public function get id() : String
      {
         if(_SafeStr_6894 == null)
         {
            return "";
         }
         return _SafeStr_6894.id + "_" + _SafeStr_5922;
      }
      
      public function set actionParameter(param1:String) : void
      {
         _SafeStr_5922 = param1;
      }
      
      public function set definition(param1:_SafeCls_3134) : void
      {
         _SafeStr_6894 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_7459 = null;
         _SafeStr_5922 = null;
         _SafeStr_6894 = null;
      }
      
      public function get startFrame() : int
      {
         return _startFrame;
      }
      
      public function get overridingAction() : String
      {
         return _overridingAction;
      }
      
      public function set overridingAction(param1:String) : void
      {
         _overridingAction = param1;
      }
      
      public function toString() : String
      {
         return "Action: " + _SafeStr_7459 + "  param: " + _SafeStr_5922;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2769 = "_-2v"
 * @identifier _SafeCls_3134 = "_-Z12"
 * @identifier _SafeStr_5922 = "_-dq"
 * @identifier _SafeStr_6894 = "_-9s"
 * @identifier _SafeStr_7459 = "_-Z20"
 */
