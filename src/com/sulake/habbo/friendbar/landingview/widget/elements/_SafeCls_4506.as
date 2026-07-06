package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   
   public class _SafeCls_4506
   {
      
      public static const CAPTION:String = "caption";
      
      public static const TITLE:String = "title";
      
      public static const _SafeStr_11336:String = "subcaption";
      
      public static const BODYTEXT:String = "bodytext";
      
      public static const SPACING:String = "spacing";
      
      public static const CATALOGBUTTON:String = "catalogbutton";
      
      public static const PROMOTEDROOMBUTTON:String = "promotedroombutton";
      
      public static const LINK:String = "link";
      
      public static const _SafeStr_10931:String = "gotoroombutton";
      
      public static const REQUESTBADGEBUTTON:String = "requestbadgebutton";
      
      public static const REQUESTBADGEBUTTONSECOND:String = "requestbadgebuttonsecond";
      
      public static const REQUESTBADGEBUTTONTHIRD:String = "requestbadgebuttonthird";
      
      public static const REQUESTBADGEBUTTONFOURTH:String = "requestbadgebuttonfourth";
      
      public static const REQUESTBADGEBUTTONFIFTH:String = "requestbadgebuttonfifth";
      
      public static const CREDITHABBLETBUTTON:String = "credithabbletbutton";
      
      public static const COMMUNITYGOALTIMER:String = "communitygoaltimer";
      
      public static const CUSTOMTIMER:String = "customtimer";
      
      public static const _SafeStr_11657:String = "gotohomeroombutton";
      
      public static const _SafeStr_11330:String = "gotocompetitionroombutton";
      
      public static const REWARDBADGE:String = "rewardbadge";
      
      public static const IMAGE:String = "image";
      
      public static const SUBMITCOMPETITIONROOM:String = "submitcompetitionroom";
      
      public static const CONCURRENTUSERSMETER:String = "concurrentusersmeter";
      
      public static const CONCURRENTUSERSINFO:String = "concurrentusersinfo";
      
      public static const DAILYQUEST:String = "dailyquest";
      
      public static const _SafeStr_11282:String = "buyvipbutton";
      
      public static const COMMUNITYGOALSCORE:String = "communitygoalscore";
      
      public static const INTERNAL_LINK_BUTTON:String = "internallinkbutton";
      
      public function _SafeCls_4506()
      {
         super();
      }
      
      public static function createHandler(param1:String) : IElementHandler
      {
         switch(param1)
         {
            case "caption":
            case "subcaption":
            case "bodytext":
               return new _SafeCls_4531();
            case "title":
               return new TitleElementHandler();
            case "spacing":
               return new _SafeCls_4530();
            case "catalogbutton":
               return new CatalogButtonElementHandler();
            case "promotedroombutton":
               return new _SafeCls_4544();
            case "link":
               return new _SafeCls_4540();
            case "gotoroombutton":
               return new _SafeCls_4526();
            case "requestbadgebutton":
            case "requestbadgebuttonsecond":
            case "requestbadgebuttonthird":
            case "requestbadgebuttonfourth":
            case "requestbadgebuttonfifth":
               return new _SafeCls_4537();
            case "credithabbletbutton":
               return new _SafeCls_4525();
            case "communitygoaltimer":
               return new _SafeCls_4541();
            case "customtimer":
               return new _SafeCls_4534();
            case "gotohomeroombutton":
               return new _SafeCls_4529();
            case "gotocompetitionroombutton":
               return new _SafeCls_4538();
            case "rewardbadge":
               return new _SafeCls_4527();
            case "image":
               return new _SafeCls_4542();
            case "submitcompetitionroom":
               return new _SafeCls_4528();
            case "concurrentusersmeter":
               return new _SafeCls_4539();
            case "concurrentusersinfo":
               return new ConcurrentUsersInfoElementHandler();
            case "dailyquest":
               return new _SafeCls_4543();
            case "buyvipbutton":
               return new _SafeCls_4536();
            case "communitygoalscore":
               return new _SafeCls_4532();
            case "internallinkbutton":
               return new _SafeCls_4535();
            default:
               return null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4506 = "_-T1K"
 * @identifier _SafeCls_4525 = "_-sp"
 * @identifier _SafeCls_4526 = "_-rz"
 * @identifier _SafeCls_4527 = "_-T1p"
 * @identifier _SafeCls_4528 = "_-a1C"
 * @identifier _SafeCls_4529 = "_-Cp"
 * @identifier _SafeCls_4530 = "_-61K"
 * @identifier _SafeCls_4531 = "_-yu"
 * @identifier _SafeCls_4532 = "_-hK"
 * @identifier _SafeCls_4534 = "_-T27"
 * @identifier _SafeCls_4535 = "_-32C"
 * @identifier _SafeCls_4536 = "_-dg"
 * @identifier _SafeCls_4537 = "_-K2h"
 * @identifier _SafeCls_4538 = "_-ov"
 * @identifier _SafeCls_4539 = "_-ps"
 * @identifier _SafeCls_4540 = "_-m1U"
 * @identifier _SafeCls_4541 = "_-CB"
 * @identifier _SafeCls_4542 = "_-Xt"
 * @identifier _SafeCls_4543 = "_-h1"
 * @identifier _SafeCls_4544 = "_-81d"
 * @identifier _SafeStr_10931 = "_-d1k"
 * @identifier _SafeStr_11282 = "_-11e"
 * @identifier _SafeStr_11330 = "_-R1D"
 * @identifier _SafeStr_11336 = "_-12v"
 * @identifier _SafeStr_11657 = "_-Sf"
 */
