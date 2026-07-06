package com.sulake.habbo.help.guidehelp
{
   public class GuideSessionData
   {
      
      public static const ROLE_UNDECIDED:uint = 0;
      
      public static const ROLE_GUIDE:uint = 1;
      
      public static const ROLE_USER:uint = 2;
      
      public static const _SafeStr_11362:int = 0;
      
      public static const _SafeStr_11185:int = 1;
      
      public static const _SafeStr_10899:int = 2;
      
      private var _SafeStr_8586:uint = 0;
      
      private var _SafeStr_5403:String = "";
      
      private var _SafeStr_6147:uint = 0;
      
      private var _SafeStr_9770:String = "";
      
      private var _SafeStr_5971:uint = 0;
      
      private var _userName:String = "";
      
      private var _SafeStr_9505:String = "";
      
      private var _SafeStr_6558:uint = 0;
      
      private var _guideName:String = "";
      
      private var _SafeStr_8789:String = "";
      
      public function GuideSessionData()
      {
         super();
      }
      
      public function isActiveSession() : Boolean
      {
         return isActiveUserSession() || isActiveGuideSession();
      }
      
      public function isActiveUserSession() : Boolean
      {
         return _SafeStr_8586 == 2 && (_SafeStr_5403 == "user_create" || _SafeStr_5403 == "user_pending" || _SafeStr_5403 == "user_ongoing" || _SafeStr_5403 == "user_feedback");
      }
      
      public function isActiveGuideSession() : Boolean
      {
         return _SafeStr_8586 == 1 && (_SafeStr_5403 == "guide_accept" || _SafeStr_5403 == "guide_ongoing" || _SafeStr_5403 == "guide_closed");
      }
      
      public function isOnGoingSession() : Boolean
      {
         return _SafeStr_5403 == "guide_ongoing" || _SafeStr_5403 == "user_ongoing";
      }
      
      public function set role(param1:uint) : void
      {
         _SafeStr_8586 = param1;
      }
      
      public function get activeWindow() : String
      {
         return _SafeStr_5403;
      }
      
      public function set activeWindow(param1:String) : void
      {
         _SafeStr_5403 = param1;
      }
      
      public function get requestType() : uint
      {
         return _SafeStr_6147;
      }
      
      public function set requestType(param1:uint) : void
      {
         _SafeStr_6147 = param1;
      }
      
      public function get requestDescription() : String
      {
         return _SafeStr_9770;
      }
      
      public function set requestDescription(param1:String) : void
      {
         _SafeStr_9770 = param1;
      }
      
      public function get userId() : uint
      {
         return _SafeStr_5971;
      }
      
      public function set userId(param1:uint) : void
      {
         _SafeStr_5971 = param1;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function get userFigure() : String
      {
         return _SafeStr_9505;
      }
      
      public function set userFigure(param1:String) : void
      {
         _SafeStr_9505 = param1;
      }
      
      public function get guideId() : uint
      {
         return _SafeStr_6558;
      }
      
      public function set guideId(param1:uint) : void
      {
         _SafeStr_6558 = param1;
      }
      
      public function get guideName() : String
      {
         return _guideName;
      }
      
      public function set guideName(param1:String) : void
      {
         _guideName = param1;
      }
      
      public function get guideFigure() : String
      {
         return _SafeStr_8789;
      }
      
      public function set guideFigure(param1:String) : void
      {
         _SafeStr_8789 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5403 = "_-ls"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6147 = "_-VJ"
 * @identifier _SafeStr_6558 = "_-lQ"
 * @identifier _SafeStr_8586 = "_-61D"
 * @identifier _SafeStr_8789 = "_-C27"
 * @identifier _SafeStr_9505 = "_-J21"
 * @identifier _SafeStr_9770 = "_-Xh"
 * @identifier _SafeStr_10899 = "_-V2"
 * @identifier _SafeStr_11185 = "_-C1l"
 * @identifier _SafeStr_11362 = "_-l1j"
 */
